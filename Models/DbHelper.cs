using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace OneGovernment.Models
{
    /// <summary>
    /// Data Access Layer (DAL) demonstrating Database Connectivity with ADO.NET,
    /// Parameterized SQL Queries (SQL Injection Prevention), and Collection Implementation (List<T>).
    /// </summary>
    public static class DbHelper
    {
        private static string GetConnectionString()
        {
            var connSettings = ConfigurationManager.ConnectionStrings["OneGovernmentDB"];
            if (connSettings != null && !string.IsNullOrEmpty(connSettings.ConnectionString))
            {
                return connSettings.ConnectionString;
            }

            // Fallback for local runtime
            string appData = AppDomain.CurrentDomain.GetData("DataDirectory") as string;
            string dbPath = System.IO.Path.Combine(appData ?? @"D:\Final\OneGovernment\App_Data", "OneGovernment.mdf");
            return $@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename={dbPath};Integrated Security=True;Connect Timeout=30";
        }

        // ==========================================
        // 1. USER AUTHENTICATION & REGISTRATION
        // ==========================================

        public static User AuthenticateUser(string emailOrPhone, string password)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"SELECT UserId, FullName, Email, PhoneNumber, Age, Role, Password, CreatedAt 
                                 FROM Users 
                                 WHERE (LOWER(Email) = LOWER(@Identifier) OR PhoneNumber = @Identifier) 
                                   AND Password = @Password";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Identifier", emailOrPhone.Trim());
                    cmd.Parameters.AddWithValue("@Password", password.Trim());

                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            return new User
                            {
                                Id = Convert.ToInt32(reader["UserId"]),
                                FullName = reader["FullName"].ToString(),
                                Email = reader["Email"].ToString(),
                                PhoneNumber = reader["PhoneNumber"] != DBNull.Value ? reader["PhoneNumber"].ToString() : "",
                                Age = reader["Age"] != DBNull.Value ? Convert.ToInt32(reader["Age"]) : 0,
                                Role = reader["Role"].ToString(),
                                Password = reader["Password"].ToString(),
                                CreatedAt = Convert.ToDateTime(reader["CreatedAt"])
                            };
                        }
                    }
                }
            }
            return null;
        }

        public static bool RegisterUser(User user, out string errorMessage)
        {
            errorMessage = string.Empty;
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                // Check if user already exists
                string checkQuery = "SELECT COUNT(1) FROM Users WHERE LOWER(Email) = LOWER(@Email)";
                using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                {
                    checkCmd.Parameters.AddWithValue("@Email", user.Email);
                    conn.Open();
                    int count = Convert.ToInt32(checkCmd.ExecuteScalar());
                    if (count > 0)
                    {
                        errorMessage = "An account with this email address already exists.";
                        return false;
                    }
                }

                // Insert new user
                string insertQuery = @"INSERT INTO Users (FullName, Email, PhoneNumber, Age, Role, Password, CreatedAt)
                                       VALUES (@FullName, @Email, @PhoneNumber, @Age, @Role, @Password, GETDATE());
                                       SELECT SCOPE_IDENTITY();";

                using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@FullName", user.FullName ?? "");
                    cmd.Parameters.AddWithValue("@Email", user.Email);
                    cmd.Parameters.AddWithValue("@PhoneNumber", (object)user.PhoneNumber ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Age", user.Age > 0 ? (object)user.Age : DBNull.Value);
                    cmd.Parameters.AddWithValue("@Role", string.IsNullOrEmpty(user.Role) ? "Citizen" : user.Role);
                    cmd.Parameters.AddWithValue("@Password", user.Password);

                    object newId = cmd.ExecuteScalar();
                    if (newId != null && newId != DBNull.Value)
                    {
                        user.Id = Convert.ToInt32(newId);
                        return true;
                    }
                }
            }
            errorMessage = "Failed to register user. Please try again.";
            return false;
        }

        public static User GetUserByEmail(string email)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "SELECT UserId, FullName, Email, PhoneNumber, Age, Role, CreatedAt FROM Users WHERE LOWER(Email) = LOWER(@Email)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email.Trim());
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            return new User
                            {
                                Id = Convert.ToInt32(reader["UserId"]),
                                FullName = reader["FullName"].ToString(),
                                Email = reader["Email"].ToString(),
                                PhoneNumber = reader["PhoneNumber"] != DBNull.Value ? reader["PhoneNumber"].ToString() : "",
                                Age = reader["Age"] != DBNull.Value ? Convert.ToInt32(reader["Age"]) : 0,
                                Role = reader["Role"].ToString(),
                                CreatedAt = Convert.ToDateTime(reader["CreatedAt"])
                            };
                        }
                    }
                }
            }
            return null;
        }

        public static bool UpdateUserProfile(User user)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"UPDATE Users 
                                 SET FullName = @FullName, 
                                     PhoneNumber = @PhoneNumber, 
                                     Age = @Age, 
                                     Role = @Role 
                                 WHERE LOWER(Email) = LOWER(@Email)";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@FullName", user.FullName ?? "");
                    cmd.Parameters.AddWithValue("@PhoneNumber", (object)user.PhoneNumber ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Age", user.Age > 0 ? (object)user.Age : DBNull.Value);
                    cmd.Parameters.AddWithValue("@Role", string.IsNullOrEmpty(user.Role) ? "Citizen" : user.Role);
                    cmd.Parameters.AddWithValue("@Email", user.Email);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public static bool UpdateUserPassword(string email, string newPassword)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "UPDATE Users SET Password = @Password WHERE LOWER(Email) = LOWER(@Email)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Password", newPassword.Trim());
                    cmd.Parameters.AddWithValue("@Email", email.Trim());

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        // ==========================================
        // 2. COLLECTIONS: SERVICE CATEGORIES & APPS
        // ==========================================

        public static List<ServiceCategory> GetAllCategories()
        {
            List<ServiceCategory> list = new List<ServiceCategory>();

            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "SELECT CategoryId, CategoryKey, CategoryName, Description, PageUrl, IsActive FROM ServiceCategories WHERE IsActive = 1 ORDER BY CategoryName";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(new ServiceCategory
                            {
                                Id = Convert.ToInt32(reader["CategoryId"]),
                                CategoryKey = reader["CategoryKey"].ToString(),
                                CategoryName = reader["CategoryName"].ToString(),
                                Description = reader["Description"].ToString(),
                                PageUrl = reader["PageUrl"].ToString(),
                                IsActive = Convert.ToBoolean(reader["IsActive"])
                            });
                        }
                    }
                }
            }
            return list;
        }

        public static string SubmitServiceApplication(ServiceApplication app)
        {
            string appNo = "OG-" + DateTime.Now.ToString("yyyyMMdd") + "-" + new Random().Next(1000, 9999);
            app.ApplicationNo = appNo;

            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"INSERT INTO ServiceApplications 
                                 (ApplicationNo, UserId, ApplicantName, ApplicantEmail, ApplicantPhone, ServiceCategory, ApplicationType, Status, Address, City, Remarks, AppliedAt)
                                 VALUES 
                                 (@AppNo, @UserId, @Name, @Email, @Phone, @Category, @Type, @Status, @Address, @City, @Remarks, GETDATE());
                                 SELECT SCOPE_IDENTITY();";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@AppNo", app.ApplicationNo);
                    cmd.Parameters.AddWithValue("@UserId", app.UserId.HasValue ? (object)app.UserId.Value : DBNull.Value);
                    cmd.Parameters.AddWithValue("@Name", app.ApplicantName ?? "");
                    cmd.Parameters.AddWithValue("@Email", app.ApplicantEmail ?? "");
                    cmd.Parameters.AddWithValue("@Phone", (object)app.ApplicantPhone ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Category", app.ServiceCategory ?? "General");
                    cmd.Parameters.AddWithValue("@Type", app.ApplicationType ?? "New Application");
                    cmd.Parameters.AddWithValue("@Status", string.IsNullOrEmpty(app.Status) ? "Submitted" : app.Status);
                    cmd.Parameters.AddWithValue("@Address", (object)app.Address ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@City", (object)app.City ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Remarks", (object)app.Remarks ?? DBNull.Value);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    return appNo;
                }
            }
        }

        public static List<ServiceApplication> GetApplicationsByUser(string email)
        {
            List<ServiceApplication> list = new List<ServiceApplication>();

            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"SELECT ApplicationId, ApplicationNo, ApplicantName, ApplicantEmail, ApplicantPhone, ServiceCategory, ApplicationType, Status, Address, City, Remarks, AppliedAt
                                 FROM ServiceApplications
                                 WHERE LOWER(ApplicantEmail) = LOWER(@Email)
                                 ORDER BY AppliedAt DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email.Trim());
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(new ServiceApplication
                            {
                                Id = Convert.ToInt32(reader["ApplicationId"]),
                                ApplicationNo = reader["ApplicationNo"].ToString(),
                                ApplicantName = reader["ApplicantName"].ToString(),
                                ApplicantEmail = reader["ApplicantEmail"].ToString(),
                                ApplicantPhone = reader["ApplicantPhone"] != DBNull.Value ? reader["ApplicantPhone"].ToString() : "",
                                ServiceCategory = reader["ServiceCategory"].ToString(),
                                ApplicationType = reader["ApplicationType"].ToString(),
                                Status = reader["Status"].ToString(),
                                Address = reader["Address"] != DBNull.Value ? reader["Address"].ToString() : "",
                                City = reader["City"] != DBNull.Value ? reader["City"].ToString() : "",
                                Remarks = reader["Remarks"] != DBNull.Value ? reader["Remarks"].ToString() : "",
                                CreatedAt = Convert.ToDateTime(reader["AppliedAt"])
                            });
                        }
                    }
                }
            }
            return list;
        }

        public static bool SaveContactInquiry(string fullName, string email, string phone, string category, string subject, string message)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"INSERT INTO ContactInquiries (FullName, Email, PhoneNumber, ServiceCategory, Subject, Message, Status, SubmittedAt)
                                 VALUES (@FullName, @Email, @Phone, @Category, @Subject, @Message, 'Open', GETDATE())";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@FullName", fullName ?? "");
                    cmd.Parameters.AddWithValue("@Email", email ?? "");
                    cmd.Parameters.AddWithValue("@Phone", (object)phone ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Category", (object)category ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Subject", subject ?? "");
                    cmd.Parameters.AddWithValue("@Message", message ?? "");

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        // ==========================================
        // 3. ADMIN PANEL DYNAMIC OPERATIONS
        // ==========================================

        // --- USERS CRUD ---
        public static List<UserRecord> GetAllUsers()
        {
            var list = new List<UserRecord>();
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "SELECT UserId, FullName, Email, PhoneNumber, Age, Role, ISNULL(Status, 'Active') AS Status, CreatedAt FROM Users ORDER BY UserId DESC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(new UserRecord
                            {
                                UserId = Convert.ToInt32(reader["UserId"]),
                                Name = reader["FullName"].ToString(),
                                Email = reader["Email"].ToString(),
                                PhoneNumber = reader["PhoneNumber"] != DBNull.Value ? reader["PhoneNumber"].ToString() : "",
                                Age = reader["Age"] != DBNull.Value ? Convert.ToInt32(reader["Age"]) : 0,
                                Role = reader["Role"].ToString(),
                                Status = reader["Status"].ToString(),
                                CreatedAt = Convert.ToDateTime(reader["CreatedAt"])
                            });
                        }
                    }
                }
            }
            return list;
        }

        public static bool CreateUserAdmin(string fullName, string email, string role, string status, string password, string phone, out string errorMessage)
        {
            errorMessage = "";
            try
            {
                using (SqlConnection conn = new SqlConnection(GetConnectionString()))
                {
                    conn.Open();
                    string checkQuery = "SELECT COUNT(1) FROM Users WHERE LOWER(Email) = LOWER(@Email)";
                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                    {
                        checkCmd.Parameters.AddWithValue("@Email", email.Trim().ToLower());
                        int count = Convert.ToInt32(checkCmd.ExecuteScalar());
                        if (count > 0)
                        {
                            errorMessage = "A user with email '" + email.Trim() + "' already exists.";
                            return false;
                        }
                    }

                    string query = @"INSERT INTO Users (FullName, Email, PhoneNumber, Role, Status, Password, CreatedAt)
                                     VALUES (@FullName, @Email, @Phone, @Role, @Status, @Password, GETDATE())";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@FullName", fullName.Trim());
                        cmd.Parameters.AddWithValue("@Email", email.Trim().ToLower());
                        cmd.Parameters.AddWithValue("@Phone", string.IsNullOrEmpty(phone) ? (object)DBNull.Value : phone.Trim());
                        cmd.Parameters.AddWithValue("@Role", string.IsNullOrEmpty(role) ? "Citizen" : role);
                        cmd.Parameters.AddWithValue("@Status", string.IsNullOrEmpty(status) ? "Active" : status);
                        cmd.Parameters.AddWithValue("@Password", string.IsNullOrEmpty(password) ? "Password123!" : password);

                        return cmd.ExecuteNonQuery() > 0;
                    }
                }
            }
            catch (Exception ex)
            {
                errorMessage = ex.Message;
                return false;
            }
        }

        public static bool CreateUserAdmin(string fullName, string email, string role, string status, string password)
        {
            string err;
            return CreateUserAdmin(fullName, email, role, status, password, null, out err);
        }

        public static bool UpdateUserAdmin(int userId, string fullName, string email, string role, string status, string phone, string password, out string errorMessage)
        {
            errorMessage = "";
            try
            {
                using (SqlConnection conn = new SqlConnection(GetConnectionString()))
                {
                    conn.Open();
                    string checkQuery = "SELECT COUNT(1) FROM Users WHERE LOWER(Email) = LOWER(@Email) AND UserId <> @UserId";
                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                    {
                        checkCmd.Parameters.AddWithValue("@Email", email.Trim().ToLower());
                        checkCmd.Parameters.AddWithValue("@UserId", userId);
                        int count = Convert.ToInt32(checkCmd.ExecuteScalar());
                        if (count > 0)
                        {
                            errorMessage = "Another user already uses email '" + email.Trim() + "'.";
                            return false;
                        }
                    }

                    string query = @"UPDATE Users 
                                     SET FullName = @FullName, Email = @Email, Role = @Role, Status = @Status,
                                         PhoneNumber = CASE WHEN @Phone IS NOT NULL THEN @Phone ELSE PhoneNumber END,
                                         Password = CASE WHEN @Password IS NOT NULL AND @Password <> '' THEN @Password ELSE Password END
                                     WHERE UserId = @UserId";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        cmd.Parameters.AddWithValue("@FullName", fullName.Trim());
                        cmd.Parameters.AddWithValue("@Email", email.Trim().ToLower());
                        cmd.Parameters.AddWithValue("@Role", role);
                        cmd.Parameters.AddWithValue("@Status", status);
                        cmd.Parameters.AddWithValue("@Phone", string.IsNullOrEmpty(phone) ? (object)DBNull.Value : phone.Trim());
                        cmd.Parameters.AddWithValue("@Password", string.IsNullOrEmpty(password) ? (object)DBNull.Value : password);

                        return cmd.ExecuteNonQuery() > 0;
                    }
                }
            }
            catch (Exception ex)
            {
                errorMessage = ex.Message;
                return false;
            }
        }

        public static bool UpdateUserAdmin(int userId, string fullName, string email, string role, string status)
        {
            string err;
            return UpdateUserAdmin(userId, fullName, email, role, status, null, null, out err);
        }

        public static bool DeleteUser(int userId)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "DELETE FROM Users WHERE UserId = @UserId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        // --- APPLICATIONS CRUD ---
        public static List<ServiceApplication> GetAllServiceApplications()
        {
            var list = new List<ServiceApplication>();
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"SELECT ApplicationId, ApplicationNo, ApplicantName, ApplicantEmail, ApplicantPhone, ServiceCategory, ApplicationType, Status, Address, City, Remarks, AppliedAt 
                                 FROM ServiceApplications 
                                 ORDER BY AppliedAt DESC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(new ServiceApplication
                            {
                                Id = Convert.ToInt32(reader["ApplicationId"]),
                                ApplicationNo = reader["ApplicationNo"].ToString(),
                                ApplicantName = reader["ApplicantName"].ToString(),
                                ApplicantEmail = reader["ApplicantEmail"].ToString(),
                                ApplicantPhone = reader["ApplicantPhone"] != DBNull.Value ? reader["ApplicantPhone"].ToString() : "",
                                ServiceCategory = reader["ServiceCategory"].ToString(),
                                ApplicationType = reader["ApplicationType"].ToString(),
                                Status = reader["Status"].ToString(),
                                Address = reader["Address"] != DBNull.Value ? reader["Address"].ToString() : "",
                                City = reader["City"] != DBNull.Value ? reader["City"].ToString() : "",
                                Remarks = reader["Remarks"] != DBNull.Value ? reader["Remarks"].ToString() : "",
                                CreatedAt = Convert.ToDateTime(reader["AppliedAt"])
                            });
                        }
                    }
                }
            }
            return list;
        }

        public static bool UpdateApplicationStatus(int applicationId, string newStatus)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "UPDATE ServiceApplications SET Status = @Status WHERE ApplicationId = @ApplicationId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Status", newStatus);
                    cmd.Parameters.AddWithValue("@ApplicationId", applicationId);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public static bool DeleteServiceApplication(int applicationId)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "DELETE FROM ServiceApplications WHERE ApplicationId = @ApplicationId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@ApplicationId", applicationId);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        // --- SERVICES / CATEGORIES CRUD ---
        public static List<ServiceCategory> GetAllServicesAdmin()
        {
            var list = new List<ServiceCategory>();
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "SELECT CategoryId, CategoryKey, CategoryName, Description, PageUrl, IsActive FROM ServiceCategories ORDER BY CategoryId ASC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(new ServiceCategory
                            {
                                Id = Convert.ToInt32(reader["CategoryId"]),
                                CategoryKey = reader["CategoryKey"].ToString(),
                                CategoryName = reader["CategoryName"].ToString(),
                                Description = reader["Description"].ToString(),
                                PageUrl = reader["PageUrl"].ToString(),
                                IsActive = Convert.ToBoolean(reader["IsActive"])
                            });
                        }
                    }
                }
            }
            return list;
        }

        public static bool CreateServiceCategory(string name, string key, string description, string pageUrl, bool isActive)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"INSERT INTO ServiceCategories (CategoryName, CategoryKey, Description, PageUrl, IsActive)
                                 VALUES (@Name, @Key, @Description, @PageUrl, @IsActive)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Name", name.Trim());
                    cmd.Parameters.AddWithValue("@Key", string.IsNullOrEmpty(key) ? name.ToLower().Replace(" ", "-") : key);
                    cmd.Parameters.AddWithValue("@Description", description ?? "");
                    cmd.Parameters.AddWithValue("@PageUrl", string.IsNullOrEmpty(pageUrl) ? "#" : pageUrl);
                    cmd.Parameters.AddWithValue("@IsActive", isActive);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public static bool UpdateServiceCategory(int categoryId, string name, string key, string description, bool isActive)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"UPDATE ServiceCategories 
                                 SET CategoryName = @Name, CategoryKey = @Key, Description = @Description, IsActive = @IsActive 
                                 WHERE CategoryId = @CategoryId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@CategoryId", categoryId);
                    cmd.Parameters.AddWithValue("@Name", name.Trim());
                    cmd.Parameters.AddWithValue("@Key", key.Trim());
                    cmd.Parameters.AddWithValue("@Description", description ?? "");
                    cmd.Parameters.AddWithValue("@IsActive", isActive);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public static bool DeleteServiceCategory(int categoryId)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "DELETE FROM ServiceCategories WHERE CategoryId = @CategoryId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@CategoryId", categoryId);
                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        // --- FORMS CRUD ---
        public static List<FormItem> GetAllForms()
        {
            var list = new List<FormItem>();
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "SELECT FormId, FormCode, FormName, AssociatedService, Status FROM ServiceForms ORDER BY FormId ASC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(new FormItem
                            {
                                FormId = Convert.ToInt32(reader["FormId"]),
                                FormCode = reader["FormCode"].ToString(),
                                FormName = reader["FormName"].ToString(),
                                AssociatedService = reader["AssociatedService"].ToString(),
                                Status = reader["Status"].ToString()
                            });
                        }
                    }
                }
            }
            return list;
        }

        public static bool CreateForm(string formName, string associatedService, string status)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string code = "FRM-" + new Random().Next(210, 999);
                string query = @"INSERT INTO ServiceForms (FormCode, FormName, AssociatedService, Status, CreatedAt)
                                 VALUES (@Code, @Name, @Service, @Status, GETDATE())";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Code", code);
                    cmd.Parameters.AddWithValue("@Name", formName.Trim());
                    cmd.Parameters.AddWithValue("@Service", associatedService.Trim());
                    cmd.Parameters.AddWithValue("@Status", string.IsNullOrEmpty(status) ? "Active" : status);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public static bool UpdateForm(int formId, string formName, string associatedService, string status)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"UPDATE ServiceForms 
                                 SET FormName = @Name, AssociatedService = @Service, Status = @Status 
                                 WHERE FormId = @FormId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@FormId", formId);
                    cmd.Parameters.AddWithValue("@Name", formName.Trim());
                    cmd.Parameters.AddWithValue("@Service", associatedService.Trim());
                    cmd.Parameters.AddWithValue("@Status", status);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public static bool DeleteForm(int formId)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "DELETE FROM ServiceForms WHERE FormId = @FormId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@FormId", formId);
                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        // --- FAQS CRUD ---
        public static List<FaqRecord> GetAllFaqs()
        {
            var list = new List<FaqRecord>();
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "SELECT FaqId, FaqCode, Question, Answer, Category, Status FROM FaqItems ORDER BY FaqId ASC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            list.Add(new FaqRecord
                            {
                                FaqId = Convert.ToInt32(reader["FaqId"]),
                                FaqCode = reader["FaqCode"].ToString(),
                                Question = reader["Question"].ToString(),
                                Answer = reader["Answer"] != DBNull.Value ? reader["Answer"].ToString() : "",
                                Category = reader["Category"].ToString(),
                                Status = reader["Status"].ToString()
                            });
                        }
                    }
                }
            }
            return list;
        }

        public static bool CreateFaq(string question, string answer, string category, string status)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string code = "FAQ-" + new Random().Next(100, 999);
                string query = @"INSERT INTO FaqItems (FaqCode, Question, Answer, Category, Status, CreatedAt)
                                 VALUES (@Code, @Question, @Answer, @Category, @Status, GETDATE())";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Code", code);
                    cmd.Parameters.AddWithValue("@Question", question.Trim());
                    cmd.Parameters.AddWithValue("@Answer", (object)answer ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Category", category.Trim());
                    cmd.Parameters.AddWithValue("@Status", string.IsNullOrEmpty(status) ? "Published" : status);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public static bool UpdateFaq(int faqId, string question, string category, string status)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"UPDATE FaqItems 
                                 SET Question = @Question, Category = @Category, Status = @Status 
                                 WHERE FaqId = @FaqId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@FaqId", faqId);
                    cmd.Parameters.AddWithValue("@Question", question.Trim());
                    cmd.Parameters.AddWithValue("@Category", category.Trim());
                    cmd.Parameters.AddWithValue("@Status", status);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public static bool DeleteFaq(int faqId)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "DELETE FROM FaqItems WHERE FaqId = @FaqId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@FaqId", faqId);
                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        // --- CONTACT / TICKETS CRUD ---
        public static List<TicketRecord> GetAllContactInquiries()
        {
            var list = new List<TicketRecord>();
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "SELECT InquiryId, FullName, Email, PhoneNumber, ServiceCategory, Subject, Message, Status, SubmittedAt FROM ContactInquiries ORDER BY SubmittedAt DESC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            int id = Convert.ToInt32(reader["InquiryId"]);
                            list.Add(new TicketRecord
                            {
                                InquiryId = id,
                                Name = reader["FullName"].ToString(),
                                CustomerEmail = reader["Email"].ToString(),
                                Problem = reader["Subject"] != DBNull.Value && !string.IsNullOrEmpty(reader["Subject"].ToString()) ? reader["Subject"].ToString() : reader["Message"].ToString(),
                                Status = reader["Status"].ToString(),
                                SubmittedAt = Convert.ToDateTime(reader["SubmittedAt"])
                            });
                        }
                    }
                }
            }
            return list;
        }

        public static bool UpdateTicketStatus(int inquiryId, string newStatus)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "UPDATE ContactInquiries SET Status = @Status WHERE InquiryId = @InquiryId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Status", newStatus);
                    cmd.Parameters.AddWithValue("@InquiryId", inquiryId);
                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public static bool DeleteTicket(int inquiryId)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = "DELETE FROM ContactInquiries WHERE InquiryId = @InquiryId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@InquiryId", inquiryId);
                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        // --- DASHBOARD METRICS ---
        public static void GetDashboardStats(out int totalApps, out int totalUsers, out int activeServices, out int pendingQueries)
        {
            totalApps = 0;
            totalUsers = 0;
            activeServices = 0;
            pendingQueries = 0;

            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM ServiceApplications", conn))
                {
                    totalApps = Convert.ToInt32(cmd.ExecuteScalar());
                }
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Users", conn))
                {
                    totalUsers = Convert.ToInt32(cmd.ExecuteScalar());
                }
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM ServiceCategories WHERE IsActive = 1", conn))
                {
                    activeServices = Convert.ToInt32(cmd.ExecuteScalar());
                }
                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM ContactInquiries WHERE Status IN ('Open', 'In Progress', 'Pending')", conn))
                {
                    pendingQueries = Convert.ToInt32(cmd.ExecuteScalar());
                }
            }
        }

        // --- PORTAL SETTINGS ---
        public static string GetPortalSetting(string key, string defaultValue = "")
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(GetConnectionString()))
                {
                    string query = "SELECT SettingValue FROM PortalSettings WHERE SettingKey = @Key";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Key", key);
                        conn.Open();
                        object res = cmd.ExecuteScalar();
                        if (res != null && res != DBNull.Value)
                        {
                            return res.ToString();
                        }
                    }
                }
            }
            catch { }
            return defaultValue;
        }

        public static string GetPortalSetting(string key)
        {
            return GetPortalSetting(key, "");
        }

        public static bool SavePortalSetting(string key, string value)
        {
            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"IF EXISTS (SELECT 1 FROM PortalSettings WHERE SettingKey = @Key)
                                     UPDATE PortalSettings SET SettingValue = @Value, UpdatedAt = GETDATE() WHERE SettingKey = @Key
                                 ELSE
                                     INSERT INTO PortalSettings (SettingKey, SettingValue, UpdatedAt) VALUES (@Key, @Value, GETDATE())";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Key", key);
                    cmd.Parameters.AddWithValue("@Value", value ?? "");
                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }
    }

    // ==========================================
    // SUPPORTING DATA TRANSFER OBJECTS (DTOs)
    // ==========================================

    public class UserRecord
    {
        public int UserId { get; set; }
        public string Name { get; set; }
        public string FullName { get { return Name; } set { Name = value; } }
        public string Email { get; set; }
        public string PhoneNumber { get; set; }
        public int Age { get; set; }
        public string Role { get; set; }
        public string Status { get; set; }
        public DateTime CreatedAt { get; set; }
    }

    public class FormItem
    {
        public int FormId { get; set; }
        public string FormCode { get; set; }
        public string FormName { get; set; }
        public string AssociatedService { get; set; }
        public string Status { get; set; }
    }

    public class FaqRecord
    {
        public int FaqId { get; set; }
        public string FaqCode { get; set; }
        public string Question { get; set; }
        public string Answer { get; set; }
        public string Category { get; set; }
        public string Status { get; set; }
    }

    public class TicketRecord
    {
        public int InquiryId { get; set; }
        public string TicketId => "TKT-" + InquiryId.ToString("D3");
        public string CustomerId => "CUS-" + (1000 + InquiryId);
        public string CustomerEmail { get; set; }
        public string Name { get; set; }
        public string Problem { get; set; }
        public string Status { get; set; }
        public DateTime SubmittedAt { get; set; }
    }
}
