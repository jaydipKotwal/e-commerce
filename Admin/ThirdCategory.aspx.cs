using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;


public partial class Admin_ThirdCategory : System.Web.UI.Page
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
        cmd = new SqlCommand("select tc.*,ct.CategoryName,sub.SubcatName from ThirdCatTbl as tc join CategoryTBL as ct on ct.CategoryId=tc.CategoryId join subcategoryTBL as sub on sub.SubcatId=tc.SubcategoryId",con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        ThirdcategoryGridview.DataSource = ds;
        ThirdcategoryGridview.DataBind();
        con.Close();

    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            FillGrid();
        }

      

    }
   
   
    protected void ThirdcategoryGridview_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "delBtn")
        {
            string id = e.CommandArgument.ToString();

            mycon();
            cmd = new SqlCommand("Delete From ThirdCatTbl where ThirdcatId=@thirdId", con);
            cmd.Parameters.AddWithValue("@thirdId", id);
            cmd.ExecuteNonQuery();
            FillGrid();

            con.Close();
        }
    }
}