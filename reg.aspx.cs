using System;
using System.Web.UI;

namespace MINI_PROJECT.T_C_D_H
{
    public partial class reg : System.Web.UI.Page
    {
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Save form values into Session
            Session["Name"] = txtName.Text;
            Session["Mobile"] = txtMobile.Text;
            Session["Email"] = txtEmail.Text;
            Session["Age"] = txtAge.Text;
            Session["Batch"] = ddlBatch.SelectedValue;
            Session["Fee"] = txtFee.Text;

            // Redirect to payment page
            Response.Redirect("payment.aspx");
        }
    }
}