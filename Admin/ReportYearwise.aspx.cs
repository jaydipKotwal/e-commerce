using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_ReportYearwise : System.Web.UI.Page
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

    void dropFill()
    {
        for (int i = 2020; i <= System.DateTime.Now.Year; i++)
        {
            DropDownYear.Items.Add(i.ToString());
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
             dropFill();
        }

       

       
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        mycon();
        cmd = new SqlCommand("SELECT * FROM OrderTbl where year(EntryDate)=@yer", con);
        cmd.Parameters.AddWithValue("@yer", DropDownYear.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        Yearwisedata.DataSource = ds;
        Yearwisedata.DataBind();
        con.Close();
    }
}