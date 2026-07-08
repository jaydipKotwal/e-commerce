using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_ReportDatewase : System.Web.UI.Page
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
        cmd = new SqlCommand("SELECT * FROM OrderTbl where convert(date, EntryDate)=@dat", con);
        cmd.Parameters.AddWithValue("@dat", DateCal.Value);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        AreaGridView.DataSource = ds;
        AreaGridView.DataBind();
        con.Close();
        
    }

    protected void Page_Load(object sender, EventArgs e)
    {
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        FillGrid();

    }
}