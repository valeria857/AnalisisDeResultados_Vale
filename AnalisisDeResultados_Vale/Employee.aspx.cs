using System;
using System.Collections.Generic;
using System.Data;
using System.Data.OleDb;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AnalisisDeResultados_Vale
{
    public partial class Employee : System.Web.UI.Page
    {
        OleDbConnection con = new OleDbConnection(@"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=C:\Users\MINEDUCYT\Desktop\3°DSA\PROF.ARCIDES\Practica5\AnalisisDeResultados_Vale\AnalisisDeresultado_vale.accdb");
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox3.Text = "";
            TextBox4.Text = "";
            TextBox5.Text = "";
            TextBox6.Text = "";
            TextBox7.Text = "";
            TextBox8.Text = "";
            TextBox9.Text = "";
            TextBox10.Text = "";
            TextBox11.Text = "";
            RadioButtonList1.ClearSelection();
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TextBox1.Text) || string.IsNullOrWhiteSpace(TextBox2.Text) ||
               string.IsNullOrWhiteSpace(TextBox3.Text) || string.IsNullOrWhiteSpace(TextBox4.Text) ||
               string.IsNullOrWhiteSpace(TextBox5.Text) || string.IsNullOrWhiteSpace(TextBox6.Text) ||
               string.IsNullOrWhiteSpace(TextBox7.Text) || string.IsNullOrWhiteSpace(TextBox8.Text) ||
               string.IsNullOrWhiteSpace(TextBox9.Text) || string.IsNullOrWhiteSpace(TextBox10.Text)||
               string.IsNullOrWhiteSpace(TextBox11.Text) || string.IsNullOrWhiteSpace(RadioButtonList1.Text))
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Por favor, complete todos los campos del formulario.')", true);
                return;
            }
            try
            {
                OleDbDataAdapter da = new OleDbDataAdapter("insert into Employee values('" + TextBox1.Text.Trim() + "','" + TextBox2.Text.Trim() + "', '" + TextBox3.Text.Trim() + "', '" + TextBox4.Text.Trim() + "', '" + TextBox5.Text.Trim() + "', '" + TextBox6.Text.Trim() + "', '" + TextBox7.Text.Trim() + "', '" + TextBox8.Text.Trim() + "','" + TextBox9.Text.Trim() + "', '" + TextBox10.Text.Trim() + "', '" + TextBox11.Text.Trim() + "', '" + RadioButtonList1.SelectedItem.Text + "')", con);
                DataSet ds = new DataSet();
                da.Fill(ds);
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Guardado con exito')", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Error al guardar')", true);
            }
        }

        protected void Button5_Click(object sender, EventArgs e)
        {
            OleDbDataAdapter da = new OleDbDataAdapter("delete from Employee where EmployeeID=" + TextBox1.Text, con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Registro Eliminado')", true);
        }

        protected void Button6_Click(object sender, EventArgs e)
        {
            OleDbDataAdapter da = new OleDbDataAdapter("select * from Employee", con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds.Tables[0];
            GridView1.DataBind();
        }

        protected void Button7_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TextBox1.Text))
            {
                Label1.Text = "Ingrese un ID para buscar";
                return;
            }

            bool temp = false;
            try
            {
                con.Open();
                OleDbCommand cmd = new OleDbCommand("select * from Employee where EmployeeID=" + TextBox1.Text.Trim(), con);
                OleDbDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    TextBox2.Text = dr.GetValue(1).ToString();
                    TextBox3.Text = dr.GetValue(2).ToString();
                    TextBox4.Text = dr.GetValue(3).ToString();
                    TextBox5.Text = dr.GetValue(4).ToString();
                    TextBox6.Text = dr.GetValue(5).ToString();
                    TextBox7.Text = dr.GetValue(6).ToString();
                    TextBox8.Text = dr.GetValue(7).ToString();
                    TextBox9.Text = dr.GetValue(8).ToString();
                    TextBox10.Text = dr.GetValue(9).ToString();
                    TextBox11.Text = dr.GetValue(10).ToString();
                    RadioButtonList1.Text = dr.GetValue(11).ToString();

                    temp = true;
                }

                if (temp == false)
                {
                    Label1.Text = "Register not found";
                }
                else
                {
                    Label1.Text = "Registro encontrado";
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Error en la busqueda')", true);
            }
            finally
            {
                con.Close();
            }
        }

        protected void Button8_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TextBox1.Text) || string.IsNullOrWhiteSpace(TextBox2.Text) ||
               string.IsNullOrWhiteSpace(TextBox3.Text) || string.IsNullOrWhiteSpace(TextBox4.Text) ||
               string.IsNullOrWhiteSpace(TextBox5.Text) || string.IsNullOrWhiteSpace(TextBox6.Text) ||
               string.IsNullOrWhiteSpace(TextBox7.Text) || string.IsNullOrWhiteSpace(TextBox8.Text) ||
               string.IsNullOrWhiteSpace(TextBox9.Text) || string.IsNullOrWhiteSpace(TextBox10.Text) ||
               string.IsNullOrWhiteSpace(TextBox11.Text))
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Por favor, complete todos los campos para actualizar el registro.')", true);
                return;
            }
            try
            {
                OleDbDataAdapter da = new OleDbDataAdapter("UPDATE Employee SET " + "LastName = '" + TextBox2.Text.Trim() + "', " + "FirstName = '" + TextBox3.Text.Trim() + "', " + "Middlelnitial = '" + TextBox4.Text.Trim() + "', " + "Address = '" + TextBox5.Text.Trim() + "', " + "City = '" + TextBox6.Text.Trim() + "', " + "[State] = '" + TextBox7.Text.Trim() + "', " + "ZipCode = '" + TextBox8.Text.Trim() + "', " + "Phone = '" + TextBox9.Text.Trim() + "', " + "EmailAddress = '" + TextBox10.Text.Trim() + "', " + "[Password] = '" + TextBox11.Text.Trim() + "', " + "[Status] = '" + RadioButtonList1.SelectedItem.Text.Trim() + "' " + "WHERE EmployeeID = " + TextBox1.Text.Trim(), con);
                DataSet ds = new DataSet();
                da.Fill(ds);
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Registro Modificado de manera exitosa')", true);
            }
            catch (Exception ex)
            {
                string mensajeError = ex.Message.Replace("'", "").Replace("\n", " ").Replace("\r", " ");
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Error real: " + mensajeError + "')", true);
            }
        }
    }
    
}