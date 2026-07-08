using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_Subcategory : System.Web.UI.Page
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
        cmd = new SqlCommand("select sub.*,cat.CategoryName from subcategoryTBL as sub join CategoryTBL as cat on sub.CategoryId=cat.CategoryId", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        GridViewSubCategory.DataSource = ds;
        GridViewSubCategory.DataBind();
        con.Close();

    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            FillGrid();
        }

      

    }
    protected void GridViewSubCategory_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DeleteSub")
        {
            string id =e.CommandArgument.ToString();

            

            mycon();
            cmd = new SqlCommand("Delete From subcategoryTBL where SubcatId=@SubId", con);
            cmd.Parameters.AddWithValue("@SubId", id);
            cmd.ExecuteNonQuery();

            FillGrid();
            con.Close();

            //Response.Write("<script>alert()</script>")
        }
    }
  
}