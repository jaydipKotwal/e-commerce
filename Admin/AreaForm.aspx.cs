using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_AreaForm : System.Web.UI.Page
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

    void StatDropFill()
    {
        mycon();
        cmd = new SqlCommand("Select * from StateTbl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        StateDorpDown.DataSource = ds;
        StateDorpDown.DataTextField = "StateName";
        StateDorpDown.DataValueField = "StateId";
        StateDorpDown.DataBind();
        con.Close();
        StateDorpDown.Items.Insert(0, "--------Select Value-------");
        StateDorpDown.Items[0].Value = "";
    }

    void CityDropdownFill()
    {
        mycon();
        cmd = new SqlCommand("Select * from CityTBl where StateId=@SId ", con);
        cmd.Parameters.AddWithValue("@SId", StateDorpDown.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        CityDropdown.DataSource = ds;
        CityDropdown.DataTextField = "CityName";
        CityDropdown.DataValueField = "CityId";
        CityDropdown.DataBind();
        con.Close();
        CityDropdown.Items.Insert(0, "--------Select Value-------");
        CityDropdown.Items[0].Value = "";



    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            StatDropFill();

            if (Request.QueryString["AreaId"] != null)
            {

                mycon();

                cmd = new SqlCommand("select * from AreaTBL where AreaID=@Areid", con);
                cmd.Parameters.AddWithValue("@Areid", Request.QueryString["AreaId"]);

                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    StateDorpDown.Text = ds.Tables[0].Rows[0]["StateId"].ToString();
                    CityDropdown.Text = ds.Tables[0].Rows[0]["CityId"].ToString();
                    AreaTxt.Text = ds.Tables[0].Rows[0]["AreaName"].ToString();
                    StatusDrop.Text = ds.Tables[0].Rows[0]["Status"].ToString();
                    CityDropdownFill();

                }

                submitBtn.Text = "Update";

                con.Close();

            }

        }
    }

    protected void StateDorpDown_SelectedIndexChanged(object sender, EventArgs e)
    {
        CityDropdownFill();
    }
    protected void submitBtn_Click(object sender, EventArgs e)
    {
        mycon();

        if (Request.QueryString["AreaId"] == null)
	{

        //already Exist 

        cmd = new SqlCommand("Select * from AreaTBL where AreaName=@Anm  ", con);
        cmd.Parameters.AddWithValue("@Anm", AreaTxt.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            if (ds.Tables[0].Rows[0]["AreaName"].ToString() == AreaTxt.Text)
            {

                Response.Write("<script>alert('Area name allready exist')</script>");

            }
        }

        else
        {

            cmd = new SqlCommand("Insert into AreaTBL values(@StetId,@CiId,@Aname,@sts) ", con);
            cmd.Parameters.AddWithValue("@StetId", StateDorpDown.Text);
            cmd.Parameters.AddWithValue("@CiId", CityDropdown.Text);
            cmd.Parameters.AddWithValue("@Aname", AreaTxt.Text);
            cmd.Parameters.AddWithValue("@sts", StatusDrop.Text);

            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('data insert')</script>");
        }


      
	}


        else if (Request.QueryString["AreaId"] != null)
        {
            cmd = new SqlCommand("Select * from AreaTBL where AreaName=@Anm and AreaID != @Aid", con);
            cmd.Parameters.AddWithValue("@Aid", Request.QueryString["AreaId"].ToString());
            cmd.Parameters.AddWithValue("@Anm", AreaTxt.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                if (ds.Tables[0].Rows[0]["AreaName"].ToString() == AreaTxt.Text)
                {

                    Response.Write("<script>alert('Category name allready exist')</script>");

                }
            }

else
	{

	
            cmd = new SqlCommand("Update AreaTBL set StateId=@StId,CityId=@CiId,AreaName=@AreName,Status=@sts where AreaID=@Aid", con);
            cmd.Parameters.AddWithValue("@StId", StateDorpDown.Text);
            cmd.Parameters.AddWithValue("@CiId", CityDropdown.Text);
            cmd.Parameters.AddWithValue("@AreName", AreaTxt.Text);
            cmd.Parameters.AddWithValue("@sts", StatusDrop.Text);

            cmd.Parameters.AddWithValue("@Aid", Request.QueryString["AreaId"]);
            cmd.ExecuteNonQuery();

            
            Response.Write("<script>alert('Update sucsussfuly')</script>");
    }
        }
        con.Close();

    }
    protected void CleareBtn_Click(object sender, EventArgs e)
    {
        StateDorpDown.SelectedIndex = 0;
        CityDropdown.SelectedIndex = 0;
        AreaTxt.Text = "";
        StateDorpDown.SelectedIndex = 0;
    }
}