using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class ecomclient_Login : System.Web.UI.Page
{

    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter da;
    DataSet ds;

    void mycon()
    {
        con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|\E-comerceDatabase.mdf;Integrated Security=True");
        con.Open();
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        
    

    }
    protected void Loginbtn_Click(object sender, EventArgs e)
    {
        mycon();
        string Email="";
        string  Password="";

        cmd = new SqlCommand("Select * from UserTbl  where Email=@em and Password=@psw",con);
        cmd.Parameters.AddWithValue("@em", LoginEmail.Text);
        cmd.Parameters.AddWithValue("@psw", LoginPassword.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        if(ds.Tables[0].Rows.Count>0)
        {
            Email = ds.Tables[0].Rows[0]["Email"].ToString();
            Password = ds.Tables[0].Rows[0]["Password"].ToString();
            Session["User"] = ds.Tables[0].Rows[0]["UserId"].ToString();
        }


        if (LoginEmail.Text ==  Email && LoginPassword.Text == Password)
        {
            
             Response.Write("<script>alert('Login Sucssefully')</script>");
             Response.Redirect("Home.aspx");
             
            
        }
        else
        {
            Response.Write("<script>alert('Invalid Information')</script>");

        }

        con.Close();
    }
}