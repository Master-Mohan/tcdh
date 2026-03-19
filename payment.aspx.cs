using System;
using System.Data.SqlClient;
using System.Configuration;

namespace MINI_PROJECT.T_C_D_H
{
    public partial class payment : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Name"] == null || Session["Mobile"] == null)
            {
                Response.Redirect("reg.aspx");
            }
        }


        protected void btnPayUPI_Click(object sender, EventArgs e)
        {
            string upiID = txtUPI.Text.Trim();

            if (upiID == "")
            {
                Response.Write("<script>alert('Please Enter UPI ID');</script>");
                return;
            }

            string name = "TCDH";
            string amount = "200";

            string upiLink = "upi://pay?pa=" + upiID + "&pn=" + name + "&am=" + amount + "&cu=INR";

            Response.Redirect(upiLink);
        }


        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            string name = Session["Name"].ToString();
            string mobile = Session["Mobile"].ToString();
            string email = Session["Email"]?.ToString() ?? "";
            int age = 0;
            int.TryParse(Session["Age"]?.ToString(), out age);
            string batch = Session["Batch"]?.ToString() ?? "";
            string fee = "200";

            string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

            try
            {

                SqlConnection con = new SqlConnection(cs);

                con.Open();

                string query = "INSERT INTO Registration(Name,Mobile,Email,Age,Batch,Fee) VALUES(@name,@mobile,@email,@age,@batch,@fee)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@mobile", mobile);
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Parameters.AddWithValue("@age", age);
                cmd.Parameters.AddWithValue("@batch", batch);
                cmd.Parameters.AddWithValue("@fee", fee);

                cmd.ExecuteNonQuery();

                con.Close();

                Session.Clear();

                Response.Redirect("web.aspx");

            }

            catch (Exception ex)
            {
                Response.Write("Database Error : " + ex.Message);
            }
        }
    }
}