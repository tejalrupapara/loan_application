using System;

public partial class Home : System.Web.UI.Page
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
                // If session expired or not logged in
                Response.Redirect("Login.aspx");
            }
        }
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        // Clear session
        Session.Clear();
        Session.Abandon();

        // Redirect to login page
        Response.Redirect("Login.aspx");
    }
}
