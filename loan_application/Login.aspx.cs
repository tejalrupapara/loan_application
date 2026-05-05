using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace YourProject
{
    public partial class UserLogin : Page
    {
        string constr = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\TEJAL_.NET\loan_application\loan_application\App_Data\Database.mdf;Integrated Security=True";
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT COUNT(*) FROM Users WHERE Email=@Email AND Password=@Password";
                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

                con.Open();
                int count = Convert.ToInt32(cmd.ExecuteScalar());

                if (count == 1)
                {
                    Session["UserEmail"] = txtEmail.Text;
                    Response.Redirect("Dashboard.aspx");
                }
                else
                {
                    lblMsg.Text = "Invalid Email or Password!";
                }
            }
        }
    }
}
