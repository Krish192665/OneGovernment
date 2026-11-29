using System;
using System.Configuration;
using System.IO;
using System.Net;
using System.Net.Mail;
using System.Text;

namespace OneGovernment.Models
{
    /// <summary>
    /// Service to send OTP and transactional notification emails via MailCraft REST API or SMTP.
    /// </summary>
    public static class EmailService
    {
        // ─────────────────────────────────────────────────────────────────
        // Configuration Helpers
        // ─────────────────────────────────────────────────────────────────

        public static string Provider => ConfigurationManager.AppSettings["EmailProvider"] ?? "MailCraft";
        public static string SmtpHost => ConfigurationManager.AppSettings["SmtpHost"] ?? "smtp.gmail.com";
        public static int SmtpPort => int.TryParse(ConfigurationManager.AppSettings["SmtpPort"], out int p) ? p : 587;
        public static bool SmtpEnableSsl => !bool.TryParse(ConfigurationManager.AppSettings["SmtpEnableSsl"], out bool ssl) || ssl;
        public static string SenderEmail => ConfigurationManager.AppSettings["SenderEmail"] ?? "";
        public static string SenderPassword => ConfigurationManager.AppSettings["SenderPassword"] ?? "";
        public static string SenderDisplayName => ConfigurationManager.AppSettings["SenderDisplayName"] ?? "One Government Portal";
        public static string ApiKey => ConfigurationManager.AppSettings["EmailApiKey"] ?? "";

        // ─────────────────────────────────────────────────────────────────
        // Public API: Send OTP Email
        // ─────────────────────────────────────────────────────────────────

        /// <summary>
        /// Sends an OTP email to the specified recipient using either MailCraft API, SMTP, Brevo, or Resend.
        /// </summary>
        public static bool SendOtpEmail(string recipientEmail, string otp, out string errorMessage)
        {
            errorMessage = string.Empty;

            if (string.IsNullOrWhiteSpace(recipientEmail))
            {
                errorMessage = "Recipient email address is required.";
                return false;
            }

            string subject = $"One Government - Password Reset OTP: {otp}";
            string htmlBody = GenerateOtpHtmlTemplate(otp, recipientEmail);
            string plainTextBody = $"Dear Citizen,\n\nYour One Government Password Reset OTP is: {otp}\n\nThis OTP is valid for 5 minutes. Please do not share this OTP with anyone.\n\nRegards,\nOne Government Portal";

            string provider = Provider.Trim().ToUpperInvariant();

            // 1. SMTP (e.g. Gmail SMTP)
            if (provider == "SMTP")
            {
                bool smtpOk = SendViaSmtp(recipientEmail, subject, htmlBody, plainTextBody, out errorMessage);
                if (smtpOk) return true;

                // If SMTP fails, attempt fallback via MailCraft if API key is present
                if (!string.IsNullOrWhiteSpace(ApiKey))
                {
                    string fallbackErr;
                    if (SendViaMailCraftApi(recipientEmail, subject, htmlBody, out fallbackErr))
                    {
                        errorMessage = string.Empty;
                        return true;
                    }
                }
                return false;
            }
            else if (provider == "MAILCRAFT")
            {
                return SendViaMailCraftApi(recipientEmail, subject, htmlBody, out errorMessage);
            }
            else if (provider == "BREVO")
            {
                return SendViaBrevoApi(recipientEmail, subject, htmlBody, out errorMessage);
            }
            else if (provider == "RESEND")
            {
                return SendViaResendApi(recipientEmail, subject, htmlBody, out errorMessage);
            }
            else
            {
                // Default: Try SMTP first
                return SendViaSmtp(recipientEmail, subject, htmlBody, plainTextBody, out errorMessage);
            }
        }

        // ─────────────────────────────────────────────────────────────────
        // 1. MailCraft REST API Implementation (https://api.mailcraft.tech)
        // ─────────────────────────────────────────────────────────────────

        public static bool SendViaMailCraftApi(string recipientEmail, string subject, string htmlBody, out string errorMessage)
        {
            errorMessage = string.Empty;

            if (string.IsNullOrWhiteSpace(ApiKey))
            {
                errorMessage = "MailCraft API Key (EmailApiKey) is not configured in Web.config.";
                return false;
            }

            try
            {
                ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls;
                var request = (HttpWebRequest)WebRequest.Create("https://api.mailcraft.tech/api/send-email");
                request.Method = "POST";
                request.ContentType = "application/json";
                request.Headers.Add("x-api-key", ApiKey.Trim());
                request.Timeout = 15000;

                var payload = new
                {
                    to = recipientEmail.Trim(),
                    subject = subject,
                    html = htmlBody
                };

                string json = Newtonsoft.Json.JsonConvert.SerializeObject(payload);
                byte[] bytes = Encoding.UTF8.GetBytes(json);
                request.ContentLength = bytes.Length;

                using (var stream = request.GetRequestStream())
                {
                    stream.Write(bytes, 0, bytes.Length);
                }

                using (var response = (HttpWebResponse)request.GetResponse())
                {
                    using (var reader = new StreamReader(response.GetResponseStream()))
                    {
                        string respText = reader.ReadToEnd();
                        return response.StatusCode == HttpStatusCode.OK || response.StatusCode == HttpStatusCode.Created;
                    }
                }
            }
            catch (WebException wex)
            {
                if (wex.Response != null)
                {
                    using (var reader = new StreamReader(wex.Response.GetResponseStream()))
                    {
                        string errJson = reader.ReadToEnd();
                        try
                        {
                            var token = Newtonsoft.Json.Linq.JObject.Parse(errJson);
                            errorMessage = token["message"] != null ? token["message"].ToString() : errJson;
                        }
                        catch
                        {
                            errorMessage = errJson;
                        }
                    }
                }
                else
                {
                    errorMessage = "MailCraft API Network Error: " + wex.Message;
                }
                return false;
            }
            catch (Exception ex)
            {
                errorMessage = "MailCraft Error: " + ex.Message;
                return false;
            }
        }

        // ─────────────────────────────────────────────────────────────────
        // 2. SMTP Implementation (System.Net.Mail)
        // ─────────────────────────────────────────────────────────────────

        public static bool SendViaSmtp(string recipientEmail, string subject, string htmlBody, string plainTextBody, out string errorMessage)
        {
            errorMessage = string.Empty;

            if (string.IsNullOrWhiteSpace(SenderEmail) || string.IsNullOrWhiteSpace(SenderPassword) || SenderPassword.Contains("your-app-password"))
            {
                errorMessage = "SMTP credentials (SenderEmail / SenderPassword) are not configured in Web.config.";
                return false;
            }

            try
            {
                using (var client = new SmtpClient(SmtpHost, SmtpPort))
                {
                    client.EnableSsl = SmtpEnableSsl;
                    client.DeliveryMethod = SmtpDeliveryMethod.Network;
                    client.UseDefaultCredentials = false;
                    client.Credentials = new NetworkCredential(SenderEmail.Trim(), SenderPassword.Trim());
                    client.Timeout = 15000;

                    using (var mail = new MailMessage())
                    {
                        mail.From = new MailAddress(SenderEmail.Trim(), SenderDisplayName);
                        mail.To.Add(new MailAddress(recipientEmail.Trim()));
                        mail.Subject = subject;
                        mail.Body = htmlBody;
                        mail.IsBodyHtml = true;
                        mail.BodyEncoding = Encoding.UTF8;
                        mail.SubjectEncoding = Encoding.UTF8;
                        mail.Priority = MailPriority.High;

                        if (!string.IsNullOrEmpty(plainTextBody))
                        {
                            var plainView = AlternateView.CreateAlternateViewFromString(plainTextBody, Encoding.UTF8, "text/plain");
                            var htmlView = AlternateView.CreateAlternateViewFromString(htmlBody, Encoding.UTF8, "text/html");
                            mail.AlternateViews.Add(plainView);
                            mail.AlternateViews.Add(htmlView);
                        }

                        ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls;

                        client.Send(mail);
                        return true;
                    }
                }
            }
            catch (SmtpException ex)
            {
                errorMessage = "SMTP Error: " + ex.Message;
                return false;
            }
            catch (Exception ex)
            {
                errorMessage = "Email Error: " + ex.Message;
                return false;
            }
        }

        // ─────────────────────────────────────────────────────────────────
        // 3. Brevo (Sendinblue) REST API Implementation
        // ─────────────────────────────────────────────────────────────────

        private static bool SendViaBrevoApi(string recipientEmail, string subject, string htmlBody, out string errorMessage)
        {
            errorMessage = string.Empty;

            if (string.IsNullOrWhiteSpace(ApiKey))
            {
                errorMessage = "Brevo API Key (EmailApiKey) is not configured in Web.config.";
                return false;
            }

            try
            {
                ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
                var request = (HttpWebRequest)WebRequest.Create("https://api.brevo.com/v3/smtp/email");
                request.Method = "POST";
                request.ContentType = "application/json";
                request.Headers.Add("api-key", ApiKey.Trim());
                request.Timeout = 15000;

                string senderName = string.IsNullOrWhiteSpace(SenderDisplayName) ? "One Government" : SenderDisplayName;
                string senderMail = string.IsNullOrWhiteSpace(SenderEmail) ? "no-reply@onegovernment.gov.in" : SenderEmail;

                var payload = new
                {
                    sender = new { name = senderName, email = senderMail },
                    to = new[] { new { email = recipientEmail } },
                    subject = subject,
                    htmlContent = htmlBody
                };

                string json = Newtonsoft.Json.JsonConvert.SerializeObject(payload);
                byte[] bytes = Encoding.UTF8.GetBytes(json);
                request.ContentLength = bytes.Length;

                using (var stream = request.GetRequestStream())
                {
                    stream.Write(bytes, 0, bytes.Length);
                }

                using (var response = (HttpWebResponse)request.GetResponse())
                {
                    return response.StatusCode == HttpStatusCode.OK || response.StatusCode == HttpStatusCode.Created;
                }
            }
            catch (WebException wex)
            {
                if (wex.Response != null)
                {
                    using (var reader = new StreamReader(wex.Response.GetResponseStream()))
                    {
                        errorMessage = "Brevo API Error: " + reader.ReadToEnd();
                    }
                }
                else
                {
                    errorMessage = "Brevo API Error: " + wex.Message;
                }
                return false;
            }
            catch (Exception ex)
            {
                errorMessage = "API Error: " + ex.Message;
                return false;
            }
        }

        // ─────────────────────────────────────────────────────────────────
        // 4. Resend REST API Implementation
        // ─────────────────────────────────────────────────────────────────

        private static bool SendViaResendApi(string recipientEmail, string subject, string htmlBody, out string errorMessage)
        {
            errorMessage = string.Empty;

            if (string.IsNullOrWhiteSpace(ApiKey))
            {
                errorMessage = "Resend API Key (EmailApiKey) is not configured in Web.config.";
                return false;
            }

            try
            {
                ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
                var request = (HttpWebRequest)WebRequest.Create("https://api.resend.com/emails");
                request.Method = "POST";
                request.ContentType = "application/json";
                request.Headers.Add("Authorization", "Bearer " + ApiKey.Trim());
                request.Timeout = 15000;

                string senderMail = string.IsNullOrWhiteSpace(SenderEmail) ? "onboarding@resend.dev" : SenderEmail;

                var payload = new
                {
                    from = $"{SenderDisplayName} <{senderMail}>",
                    to = new[] { recipientEmail },
                    subject = subject,
                    html = htmlBody
                };

                string json = Newtonsoft.Json.JsonConvert.SerializeObject(payload);
                byte[] bytes = Encoding.UTF8.GetBytes(json);
                request.ContentLength = bytes.Length;

                using (var stream = request.GetRequestStream())
                {
                    stream.Write(bytes, 0, bytes.Length);
                }

                using (var response = (HttpWebResponse)request.GetResponse())
                {
                    return response.StatusCode == HttpStatusCode.OK || response.StatusCode == HttpStatusCode.Created;
                }
            }
            catch (WebException wex)
            {
                if (wex.Response != null)
                {
                    using (var reader = new StreamReader(wex.Response.GetResponseStream()))
                    {
                        errorMessage = "Resend API Error: " + reader.ReadToEnd();
                    }
                }
                else
                {
                    errorMessage = "Resend API Error: " + wex.Message;
                }
                return false;
            }
            catch (Exception ex)
            {
                errorMessage = "API Error: " + ex.Message;
                return false;
            }
        }

        // ─────────────────────────────────────────────────────────────────
        // Professional Responsive HTML Email Template
        // ─────────────────────────────────────────────────────────────────

        private static string GenerateOtpHtmlTemplate(string otp, string recipientEmail)
        {
            return $@"<!DOCTYPE html>
<html lang=""en"">
<head>
    <meta charset=""UTF-8"" />
    <meta name=""viewport"" content=""width=device-width, initial-scale=1.0"" />
    <title>One Government - OTP Verification</title>
</head>
<body style=""margin:0; padding:0; background-color:#f1f5f9; font-family:-apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; color:#1e293b;"">
    <table role=""presentation"" width=""100%"" border=""0"" cellspacing=""0"" cellpadding=""0"" style=""background-color:#f1f5f9; padding:30px 10px;"">
        <tr>
            <td align=""center"">
                <!-- Main Container -->
                <table role=""presentation"" width=""100%"" border=""0"" cellspacing=""0"" cellpadding=""0"" style=""max-width:560px; background-color:#ffffff; border-radius:12px; box-shadow:0 4px 18px rgba(0,0,0,0.06); overflow:hidden;"">
                    
                    <!-- Header -->
                    <tr>
                        <td style=""background:linear-gradient(135deg, #1e3a8a 0%, #2563eb 100%); padding:28px 30px; text-align:center;"">
                            <h1 style=""margin:0; font-size:24px; font-weight:700; color:#ffffff; letter-spacing:0.5px;"">
                                &#127963; One Government
                            </h1>
                            <p style=""margin:6px 0 0 0; font-size:13px; color:#dbeafe; letter-spacing:0.3px;"">
                                Unified Citizen Services Platform
                            </p>
                        </td>
                    </tr>

                    <!-- Body Content -->
                    <tr>
                        <td style=""padding:32px 30px 24px 30px;"">
                            <h2 style=""margin:0 0 12px 0; font-size:20px; font-weight:600; color:#0f172a;"">
                                Password Reset Request
                            </h2>
                            <p style=""margin:0 0 16px 0; font-size:15px; line-height:1.6; color:#475569;"">
                                Hello,
                            </p>
                            <p style=""margin:0 0 24px 0; font-size:15px; line-height:1.6; color:#475569;"">
                                We received a request to reset the password associated with your account (<strong>{System.Web.HttpUtility.HtmlEncode(recipientEmail)}</strong>). Use the One-Time Password (OTP) below to verify your identity:
                            </p>

                            <!-- OTP Box -->
                            <table role=""presentation"" width=""100%"" border=""0"" cellspacing=""0"" cellpadding=""0"" style=""margin:20px 0;"">
                                <tr>
                                    <td align=""center"">
                                        <div style=""display:inline-block; background-color:#eff6ff; border:2px dashed #3b82f6; border-radius:10px; padding:18px 36px; text-align:center;"">
                                            <span style=""display:block; font-size:11px; font-weight:600; text-transform:uppercase; letter-spacing:2px; color:#3b82f6; margin-bottom:6px;"">
                                                Your 6-Digit OTP
                                            </span>
                                            <span style=""font-size:36px; font-weight:800; letter-spacing:8px; color:#1d4ed8; font-family:Consolas, 'Courier New', monospace;"">
                                                {otp}
                                            </span>
                                        </div>
                                    </td>
                                </tr>
                            </table>

                            <!-- Expiry Info -->
                            <div style=""background-color:#fef3c7; border-left:4px solid #f59e0b; padding:12px 14px; border-radius:4px; margin:22px 0;"">
                                <p style=""margin:0; font-size:13px; color:#92400e; line-height:1.5;"">
                                    &#9200; <strong>Notice:</strong> This OTP is valid for <strong>5 minutes</strong>. Do not refresh or close the verification page until submitted.
                                </p>
                            </div>

                            <!-- Security Warning -->
                            <p style=""margin:20px 0 0 0; font-size:13px; color:#64748b; line-height:1.6;"">
                                &#128274; <strong>Security Tip:</strong> Never share this OTP with anyone. Official One Government representatives will never ask for your OTP or password.
                            </p>
                            <p style=""margin:12px 0 0 0; font-size:13px; color:#94a3b8; line-height:1.5;"">
                                If you did not request a password reset, you can safely ignore this email. Your current password will remain active.
                            </p>
                        </td>
                    </tr>

                    <!-- Footer -->
                    <tr>
                        <td style=""background-color:#f8fafc; border-top:1px solid #e2e8f0; padding:20px 30px; text-align:center;"">
                            <p style=""margin:0; font-size:12px; color:#94a3b8;"">
                                &copy; {DateTime.Now.Year} One Government Portal. All rights reserved.
                            </p>
                            <p style=""margin:4px 0 0 0; font-size:11px; color:#cbd5e1;"">
                                This is an automated message. Please do not reply directly to this email.
                            </p>
                        </td>
                    </tr>

                </table>
            </td>
        </tr>
    </table>
</body>
</html>";
        }
    }
}
