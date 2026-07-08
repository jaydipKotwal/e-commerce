using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class ecomclient_ClientMasterPage : System.Web.UI.MasterPage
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
    void fillcategory()
    {
        mycon();
        cmd = new SqlCommand("Select CategoryName,CategoryId from CategoryTBL", con);
        da = new SqlDataAdapter(cmd);
        dt = new DataTable();
        da.Fill(dt);
        categoryList.DataSource = dt;
        categoryList.DataBind();
        con.Close();
    }

    void menubarFillcategory()
    {
        mycon();
        cmd = new SqlCommand("Select * from CategoryTBL", con);
        da = new SqlDataAdapter(cmd);
        dt = new DataTable();
        da.Fill(dt);
        showCategory.DataSource = dt;
        showCategory.DataBind();
        con.Close();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            fillcategory();
            menubarFillcategory();
            if (Session["User"] != null)
            {

                cmd = new SqlCommand("Select * from UserTbl  where UserId=@uid ", con);
                cmd.Parameters.AddWithValue("@uid", Session["User"]);
                da = new SqlDataAdapter(cmd);
                dt = new DataTable();
                da.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    lblname.Text = "Wellcome' "+dt.Rows[0]["Name"].ToString();
                }
                Session["ShopUser"] = Session["User"].ToString();

            }
        }
    }

    protected void categoryList_ItemCommand(object source, DataListCommandEventArgs e)
    {
        string cid = e.CommandArgument.ToString();
        Response.Redirect("product.aspx?catid=" + cid);
    }


    protected void showCategory_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        Repeater subcat = e.Item.FindControl("subCategory") as Repeater;
        HiddenField hind = e.Item.FindControl("hidCatid") as HiddenField;
        mycon();
        cmd = new SqlCommand("Select * from subcategoryTBL where CategoryId=@cid", con);
        cmd.Parameters.AddWithValue("@cid", hind.Value);
        da = new SqlDataAdapter(cmd);
        dt = new DataTable();
        da.Fill(dt);
        subcat.DataSource = dt;
        subcat.DataBind();
        con.Close();

    }
    protected void subCategory_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        Repeater thirdcat = e.Item.FindControl("thirdCategory") as Repeater;
        HiddenField hind = e.Item.FindControl("hidThirId") as HiddenField;
        mycon();
        cmd = new SqlCommand("Select * from ThirdCatTbl where SubcategoryId=@sub ", con);
        cmd.Parameters.AddWithValue("@sub", hind.Value);
        da = new SqlDataAdapter(cmd);
        dt = new DataTable();
        da.Fill(dt);
        thirdcat.DataSource = dt;
        thirdcat.DataBind();
        con.Close();
    }
  
    protected void logOut_Click(object sender, EventArgs e)
    {
        Session.Clear();     
        Session.Abandon();     
        lblname.Text = "User";
    }
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        Response.Redirect("product.aspx?proName=" + searchInput.Text);

        
    }
    protected void searchInput_TextChanged(object sender, EventArgs e)
    {

    }
}
