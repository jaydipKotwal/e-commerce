using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class ecomclient_singleProduct : System.Web.UI.Page
{
    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter da;
    DataTable dt;

    

    void mycon()
    {
        con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|\E-comerceDatabase.mdf;Integrated Security=True");
        con.Open();
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        mycon();
        cmd = new SqlCommand("select * from ProductTBL where ProductId=@proid ", con);
        cmd.Parameters.AddWithValue("@proid", Request.QueryString["pid"]);

        da = new SqlDataAdapter(cmd);
        dt = new DataTable();
        da.Fill(dt);
        sigleProductFill.DataSource = dt;
        sigleProductFill.DataBind();
        con.Close();
      
       
    }
  
    
    protected void sigleProductFill_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        Repeater colfill = e.Item.FindControl("colorFill") as Repeater;
        HiddenField hindpid = e.Item.FindControl("productId") as HiddenField;

         TextBox qn = e.Item.FindControl("Qty") as TextBox;
        
        mycon();

        cmd = new SqlCommand("select * from SpecificationOptionTBL as sop join SpecificationProduct as spro on sop.SpeficationOpId=spro.SpecificationOption where ProductID=@proid ", con);
        cmd.Parameters.AddWithValue("@proid", hindpid.Value);
        da = new SqlDataAdapter(cmd);
        dt = new DataTable();
        da.Fill(dt);
        colfill.DataSource = dt;
        colfill.DataBind();
        con.Close();
    }
    protected void buyBtn_Click(object sender, EventArgs e)
    {
        if (Session["User"] == null)
        {
            Response.Redirect("Login.aspx");
        }

    }
    protected void AddToCardBtn_Click(object sender, EventArgs e)
    {
        mycon();

        if (Session["User"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        else
 
        {
            string uniq = "Null";
          int qnt=1;
            cmd = new SqlCommand("insert into CartTbl values(@uniq,@userId,@proId,@qty)", con);
            cmd.Parameters.AddWithValue("@uniq", uniq);
            cmd.Parameters.AddWithValue("@userId", Session["User"]);
            cmd.Parameters.AddWithValue("@proId", Request.QueryString["pid"]);
            cmd.Parameters.AddWithValue("@qty",qnt);
            cmd.ExecuteNonQuery();
           
            Response.Redirect("AddToCart.aspx");
        }
        con.Close();


    }
}