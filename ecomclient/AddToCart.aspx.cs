using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
public partial class ecomclient_AddToCart : System.Web.UI.Page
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
    void filldata()
    {
        if (Session["User"] != null)
        {
            mycon();

            cmd = new SqlCommand("SELECT pro.ProImg,pro.ProductName,pro.ProductPrice,SUM(cart.Qty) AS TotalQty,cart.ProductId FROM ProductTBL AS pro JOIN CartTbl AS cart ON pro.ProductId = cart.ProductId WHERE cart.UserId =@uid GROUP BY pro.ProductId, pro.ProductName,pro.ProImg,pro.ProductPrice,cart.ProductId", con);
            cmd.Parameters.AddWithValue("@uid", Session["User"]);
            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);
            cart.DataSource = dt;
            cart.DataBind();

            con.Close();
        }
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            filldata();
        }
     

    }
    protected void cart_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "delt")
        {
            string id = e.CommandArgument.ToString();


            mycon();
            cmd = new SqlCommand("Delete From CartTbl where ProductId=@pId AND UserId=@uid ", con);
            cmd.Parameters.AddWithValue("@pId", id);
            cmd.Parameters.AddWithValue("@uid", Session["User"]);
            cmd.ExecuteNonQuery();
            con.Close();
            filldata();
        }
    }
    protected void btn_Click(object sender, EventArgs e)
    {
        mycon();
       

        foreach (RepeaterItem item in cart.Items)
        {
            CheckBox chk = (CheckBox)item.FindControl("flexCheckDefault2");
            HiddenField hdnId = (HiddenField)item.FindControl("hdnId");

            if (chk != null && chk.Checked)
            {
                string productId = hdnId.Value;

               
                cmd = new SqlCommand("DELETE FROM CartTbl WHERE ProductId=@pid AND UserId=@uid", con);
                cmd.Parameters.AddWithValue("@pid", productId);
                cmd.Parameters.AddWithValue("@uid", Session["User"]);
                cmd.ExecuteNonQuery();
              
            }
        }

        con.Close();
        filldata();


      
    }
  
    protected void cart_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {

    }
    protected void UpdateBtn_Click(object sender, EventArgs e)
    {
        mycon();
        foreach (RepeaterItem item in cart.Items)
        {
            TextBox upd = (TextBox)item.FindControl("Updateqnty") as TextBox;
            HiddenField hdnId = (HiddenField)item.FindControl("HiddenField1");


            cmd = new SqlCommand("Update CartTbl set Qty=@tqnt where UserId=@uid and ProductId=@pid ", con);
            cmd.Parameters.AddWithValue("@uid", Session["User"]);
            cmd.Parameters.AddWithValue("@pid", hdnId.Value);
            cmd.Parameters.AddWithValue("@tqnt", upd.Text);
            cmd.ExecuteNonQuery();
        }

      
       

        con.Close();
    }
}