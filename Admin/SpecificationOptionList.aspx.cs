using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
public partial class Admin_SpecificationOptionList : System.Web.UI.Page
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

    void FillGrid()
    {
        mycon();
        cmd = new SqlCommand("select sop.*,spt.SpecifiName from SpecificationOptionTBL as sop join SpecificationTypeTBL as spt on spt.SpecificationID=sop.SpacificationOption", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        SpecificationOptionGridView.DataSource = ds;
        SpecificationOptionGridView.DataBind();
        con.Close();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            FillGrid(); 
        }
    }
    protected void SpecificationOptionGridView_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "DeleteBtn")
        {
            string id = e.CommandArgument.ToString();

            mycon();
            cmd = new SqlCommand("Delete From SpecificationOptionTBL where SpeficationOpId=@SOptionId ", con);

            cmd.Parameters.AddWithValue("@SOptionId", id);
            cmd.ExecuteNonQuery();
            con.Close();
            FillGrid();
        }
    }
}