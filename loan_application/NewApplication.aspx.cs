using System;
using System.Data.SqlClient;
using System.Xml.Linq;

public partial class NewApplication : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

            // Check login session
            if (Session["UserEmail"] != null)
            {
                lblUser.Text = Session["UserEmail"].ToString();
            }
            else
            {
                // Redirect if user is not logged in
                Response.Redirect("Login.aspx");
            }
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        // Check page validation
        if (Page.IsValid)
        {
            // Fetch values (for future DB use)
            string accNo = txtAccNo.Text;
            string name = txtName.Text;
            string category = ddlCategory.SelectedItem.Text;
            string type = ddlType.SelectedItem.Text;
            string issueDate = txtDate.Text;
            string amount = txtAmount.Text;
            string address = txtAddress.Text;
            string remarks = txtRemarks.Text;

            // Demo success message
            lblMsg.ForeColor = System.Drawing.Color.Green;
            lblMsg.Text = "Loan Application Submitted Successfully!";

            // Clear form
            txtAccNo.Text = "";
            txtName.Text = "";
            txtDate.Text = "";
            txtAmount.Text = "";
            txtAddress.Text = "";
            txtRemarks.Text = "";
            ddlCategory.SelectedIndex = 0;
            ddlType.SelectedIndex = 0;
        }
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("Login.aspx");
    }

    protected void txtAccNo_TextChanged(object sender, EventArgs e)
    {
        string conStr = @"Data Source=(LocalDB)\MSSQLLocalDB;
                      AttachDbFilename=D:\TEJAL_.NET\loan_application\loan_application\App_Data\Database.mdf;
                      Integrated Security=True";

        using (SqlConnection con = new SqlConnection(conStr))
        {
            con.Open();

            string query = "SELECT * FROM Account WHERE SavingActNo = @SavingActNo";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@SavingActNo", txtAccNo.Text);

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    // Example: Auto-fill name if record found
                    txtName.Text = dr["Name"].ToString();
                    txtAddress.Text = dr["Address"].ToString();
                }
                else
                {
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    lblMsg.Text = "Account Number not found!";
                }
            }
        }
    }
}

