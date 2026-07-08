using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;


public partial class Admin_ProductList : System.Web.UI.Page
{

    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter da;
    DataSet ds;

    void mycon()
    {
        con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|E-comerceDatabase.mdf;Integrated Security=True");
        con.Open();
    }
    void FillGrid()
    {
        mycon();
        cmd = new SqlCommand("select pt.*,cat.CategoryName,sub.SubcatName,thid.ThirdCatName,bran.BrandName from ProductTBL as pt join CategoryTBL as cat  on cat.CategoryId=pt.CategoryId join subcategoryTBL as sub on sub.SubcatId=pt.SubcategoryId join ThirdCatTbl as thid on thid.ThirdcatId=pt.ThirdCategoryId join BrandTbl as bran on bran.BrandId=pt.BrandId ", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        ProductGridView.DataSource = ds;
        ProductGridView.DataBind();
        con.Close();
    }

    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            FillGrid();
        }
    }
    protected void ProductGridView_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "delelBtn")
        {
            string id = e.CommandArgument.ToString();

            mycon();

            cmd = new SqlCommand("Delete From ProductTBL where ProductId=@proId",con);
            cmd.Parameters.AddWithValue("@proId", id);
            cmd.ExecuteNonQuery();
            FillGrid();
            con.Close();
            
        }
    }
   
    protected void ProductGridView_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        ProductGridView.PageIndex = e.NewPageIndex;
        FillGrid();
    }
}