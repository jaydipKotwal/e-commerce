using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
public partial class Admin_AreaList : System.Web.UI.Page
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
        cmd = new SqlCommand("select are.*, cit.CityName,st.StateName from AreaTBL as are join StateTbl as st on st.StateId=are.StateId join CityTBl as cit on cit.CityId=are.CityId", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        AreaGridView.DataSource = ds;
        AreaGridView.DataBind();
        con.Close();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            FillGrid();

        
        }
    }
    protected void AreaGridView_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName=="DeleteBtn")
        {
            string id = e.CommandArgument.ToString();


            mycon();
            cmd = new SqlCommand("Delete From AreaTBL where AreaID=@AreId ", con);

            cmd.Parameters.AddWithValue("@AreId", id);
            cmd.ExecuteNonQuery();
            con.Close();
            FillGrid();
        }
    }
}