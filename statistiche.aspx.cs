using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using InfoSoftGlobal;
using Utilities;
using MySql.Data.MySqlClient;


public partial class statistiche : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        AggiornaAccesso aggacc = new AggiornaAccesso();
        aggacc.getAggiornaAccesso(Session["pathDb"].ToString(), Session["IdUtente"].ToString(), "NO");
        //lnkComments.PostBackUrl = "ssl/areautente/scambioInfo.aspx?FormID=0&Form=studyDocuments.aspx&Pagina=Documenti&nomeTbVisita=&IDTIPVIS=0&SemId=";
        //btnQuestionario.Visible = false;
        CreateChart();
        lnkGestioneQuery.PostBackUrl = "~/ssl/gestioneQuery.aspx?FormID=2&Form=elencoPazienti.aspx&IDTIPVIS=0&nomeVisit=&Pagina=&SemId=";
    }

    public void CreateChart()
    {
         SqlCentro.SelectCommand = "SELECT count(idPaziente) as totpaz, tbCentri.* from tbCentri" +
                            " LEFT JOIN TbPazienti on tbCentri.idCentro=TbPazienti.idCentro where NumCentro not in ('00','99') group by tbCentri.idCentro order by NumCentro";
        SqlCentro.DataBind();
        Repeater3.DataBind();
        double totarru = 0;
        for (int i = 0; i < Repeater3.Items.Count; i++)
        {
            RepeaterItem r = Repeater3.Items[i];
            Label lblTotPaz = r.FindControl("lblTotPaz") as Label;
            if (lblTotPaz.Text != "")
            {
                totarru = totarru + Convert.ToDouble(lblTotPaz.Text);
            }
        }
        lblTotale.Text = totarru.ToString();

    }
    protected void CreaTabelleTotali(object sender, EventArgs e)
    {
        SqlTotale.SelectCommand = "SELECT Primario, concat('\"',NumCentro,'\"') as newNumCentro, Descrizione, Citta, NumPaz, " +
                  "TbVisita.DatVis as V0,TbVisita1.DatVis as V1, TbVisita2.DatVis as V2, TbVisita3.DatVis as V3, TbVisita4.DatVis as V4" +
        " FROM (((((TbCentri " +
        " Left JOIN TbPazienti ON (TbCentri.IdCentro = TbPazienti.IdCentro))" +
        " left JOIN TbVisita ON (TbPazienti.IdPaziente = TbVisita.IdPaziente And TbVisita.IdTIPVIS=1))" +
        " left JOIN TbVisita TbVisita1 ON (TbPazienti.IdPaziente = TbVisita1.IdPaziente And TbVisita1.IdTIPVIS=2))" +
        " left JOIN TbVisita TbVisita2 ON (TbPazienti.IdPaziente = TbVisita2.IdPaziente And TbVisita2.IdTIPVIS=3))" +
        " left JOIN TbVisita TbVisita3 ON (TbPazienti.IdPaziente = TbVisita3.IdPaziente And TbVisita3.IdTIPVIS=4))" +
        " left JOIN TbVisita TbVisita4 ON (TbPazienti.IdPaziente = TbVisita4.IdPaziente And TbVisita4.IdTIPVIS=5)" +
        " where TbCentri.NumCentro not in ('00','99')" +
        " Order BY TbCentri.NumCentro, Descrizione, Citta, NumPaz";
        SqlTotale.DataBind();
        grwTotale.DataBind();
        Response.Clear();
        Response.AddHeader("content-disposition", "attachment;filename=Export1.xls");
        Response.Charset = "";
        Response.ContentType = "application/vnd.xls";

        System.IO.StringWriter stringWrite = new System.IO.StringWriter();

        HtmlTextWriter htmlWrite = new HtmlTextWriter(stringWrite);

        htmlWrite.WriteLine();
        //calcolo il totale dei pazienti
        MySqlConnection cn;
        cn = new MySqlConnection(Session["pathDb"].ToString());
        cn.Open();
        string sql = "";
        sql = "Select count(*) as TotPaz from TbPazienti ";
        MySqlCommand cmdci = new MySqlCommand(sql, cn);
        MySqlDataReader rdrci = cmdci.ExecuteReader();
        string TotalePaz = "0";
        if (rdrci.HasRows)
        {
            rdrci.Read();
            TotalePaz = rdrci[0].ToString();
        }
        rdrci.Close();
        cn.Close();
        htmlWrite.WriteLine("<strong><font size='4'>Studio Test&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Totale pazienti: " + TotalePaz + "</font></strong>");
        // viene reindirizzato il rendering verso la stringa in uscita 
        grwTotale.RenderControl(htmlWrite);
        Response.Write(stringWrite.ToString());
        Response.End();
    }

    protected void CreaTabelleAE(object sender, EventArgs e)
    {
        SqlAE.SelectCommand = "SELECT Primario, concat('\"',NumCentro,'\"') as newNumCentro, TbCentri.Descrizione, Citta, NumPaz, " +
                  "if(IdCorrelazione=1,'non correlato','correlato') as Correlazione,Trattamento,Classificazione,esito,intensita,TbAe.Descrizione as newDesc, TbAE.*" +
        " FROM ((((((TbCentri " +
        " inner JOIN TbPazienti ON TbCentri.IdCentro = TbPazienti.IdCentro)" +
        " inner JOIN TbAE ON TbPazienti.IdPaziente = TbAE.IdPaziente)" +
        " left join ae_lsClassificazione on TbAE.idClassificazione=ae_lsClassificazione.IdClassificazione)" +
        " left JOIN ae_lstrattamento ON TbAE.IdTrattamento = ae_lstrattamento.IdTrattamento)" +
        " left JOIN ae_lsesito ON TbAE.Idesito = ae_lsesito.Idesito)" +
       " left JOIN ae_lsintensita ON TbAE.Idintensita = ae_lsintensita.Idintensita)" +
        " Order BY TbCentri.NumCentro, TbCentri.Descrizione, Citta, NumPaz";
        SqlAE.DataBind();
        grwAE.DataBind();
        Response.Clear();
        Response.AddHeader("content-disposition", "attachment;filename=Export1.xls");
        Response.Charset = "";
        Response.ContentType = "application/vnd.xls";

        System.IO.StringWriter stringWrite = new System.IO.StringWriter();

        HtmlTextWriter htmlWrite = new HtmlTextWriter(stringWrite);

        htmlWrite.WriteLine();
        //calcolo il totale dei pazienti

        htmlWrite.WriteLine("<strong><font size='4'>Studio Test - Tracking safety event " + String.Format("{0:MMMM}", DateTime.Today) + " " + DateTime.Today.Year + "</font></strong>");
        // viene reindirizzato il rendering verso la stringa in uscita 
        grwAE.RenderControl(htmlWrite);
        Response.Write(stringWrite.ToString());
        Response.End();
    }

    protected void CreaTabelleUscita(object sender, EventArgs e)
    {
        SqlCS.SelectCommand = "SELECT Primario, concat('\"',NumCentro,'\"')  as newNumCentro, Descrizione, Citta, NumPaz, " +
                  " MotivoUscita,if(StudioCompletato=2,'Si','No') as DropOut,tbuscitastudio.*" +
        " FROM (((TbCentri " +
        " inner JOIN TbPazienti ON TbCentri.IdCentro = TbPazienti.IdCentro)" +
        " inner JOIN tbuscitastudio ON TbPazienti.IdPaziente = tbuscitastudio.IdPaziente)" +
        " left JOIN lsmotivouscita ON tbuscitastudio.IdMotivoUscita = lsmotivouscita.IdMotivoUscita)" +
        " Order BY TbCentri.NumCentro, Descrizione, Citta, NumPaz";
        SqlCS.DataBind();
        grwCS.DataBind();
        Response.Clear();
         Response.AddHeader("content-disposition", "attachment;filename=Export1.xls");
        Response.Charset = "";
        Response.ContentType = "application/vnd.xls";

        System.IO.StringWriter stringWrite = new System.IO.StringWriter();

        HtmlTextWriter htmlWrite = new HtmlTextWriter(stringWrite);

        htmlWrite.WriteLine();
        //calcolo il totale dei pazienti

        htmlWrite.WriteLine("<strong><font size='4'>Studio Test - Conclusione dello studio " + String.Format("{0:MMMM}", DateTime.Today) + " " + DateTime.Today.Year + "</font></strong>");
        // viene reindirizzato il rendering verso la stringa in uscita 
        grwCS.RenderControl(htmlWrite);
        Response.Write(stringWrite.ToString());
        Response.End();
    }
    

    protected override void Render(HtmlTextWriter writer)
    {
        // Ensure that the control is nested in a server form.
        if (Page != null)
        {
            Page.VerifyRenderingInServerForm(this);
        }
        base.Render(writer);
    }


    public override void VerifyRenderingInServerForm(Control control)
    {
        //Do nothing
    }
}
