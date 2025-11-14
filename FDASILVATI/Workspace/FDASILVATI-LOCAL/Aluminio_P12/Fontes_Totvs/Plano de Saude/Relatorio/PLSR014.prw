#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PLSMGER.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "SHELL.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSR014   บAutor  ณMicrosiga           บ Data ณ  25/04/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Conferencia da configura็ใo EFD Contrubui็๕es              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PLSR014()
Local aArea 		:= GetArea()
Local oReport
Private cPerg := "PLR014"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Ajusta perguntas                                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CriaSX1() //cria pergunta...

dbSelectArea("B0I")
dbSetOrder(4)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInterface de impressao                                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oReport := ReportDef()
oReport:PrintDialog()

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportDef บAutor  ณMicrosiga           บ Data ณ  06/18/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportDef()
Local cPerg		:= "PLR014"
Local cDesc1    := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2    := "de confer๊ncia para a configura็ใo do EFD."
Local cDesc3    := "RELATORIO CONFERสNCIA EFD CONTRIBUIวีES"
Local cTitulo   := cDesc3
Local oReport
Local oSection1,oSection2
Local aOrdem 	:= {}
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriacao do componente de impressao                                      ณ
//ณ                                                                        ณ
//ณTReport():New                                                           ณ
//ณExpC1 : Nome do relatorio                                               ณ
//ณExpC2 : Titulo                                                          ณ
//ณExpC3 : Pergunte                                                        ณ
//ณExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ณ
//ณExpC5 : Descricao                                                       ณ
//ณ                                                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oReport := TReport():New("PLR014",cTitulo, cPerg,{|oReport| ReportPrint(oReport)},cDesc3)

Pergunte(cPerg,.F.)
oReport:SetLandscape()

//oSection1 := TRSection():New(oReport,"Vendedores","TRB") 
//TRCell():New(oSection1,"F2_VEND1","TRB","Vendedor")
//TRCell():New(oSection1,"A3_NOME","TRB")
//TRFunction():New(oSection1:Cell("F2_VEND1"),NIL,"COUNT",NIL,NIL,NIL,NIL,.F.)
oSection1 := TRSection():New(oReport,cTitulo,"TRB1")  //TRSection():New(oReport, "", {"TRB"}, aOrdem /*{}*/, .F., .F.)
                                                     
TRCell():New( oSection1 ,"ID"		,"TRB1","ID"   				,"@!",05,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"TPREG"	,"TRB1","Tp Reg"				,"@!",04,/*lPixel*/,{|| IIf(TRB->TPREG=='1','I100',IIf(TRB->TPREG=='2','I200','I300') ) })
TRCell():New( oSection1 ,"CST"		,"TRB1",'CST'				,"@!",02,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"VALOR"	,"TRB1","Vlr Registro" 		,"@E 999,999,999,999.99",16,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"VDEGER"	,"TRB1","Vlr Ded Geral" 		,"@E 999,999,999,999.99",15,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"VDEESP"	,"TRB1",'Vlr Ded Espec'  	,"@E 999,999,999,999.99",15,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"ALQPIS"	,"TRB1","Alํq.PIS"  			,"@E 999.99",05,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"ALQCOF"	,"TRB1","Alํq.COF"	  		,"@E 999.99",05,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"BLOCOI"	,"TRB1","Class.Bl.I"	        ,"@!",08,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"NATREC"	,"TRB1","Tab.Nat.Rec"		,"@!",04,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"CNATRE"	,"TRB1","Cod.Nat.Rec"		,"@!",03,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"GRPNAT" 	,"TRB1","Grp.Nat.Rec"		,"@!",02,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"DTFIMN"   ,"TRB1","Dt.Fim N.R."        ,"@D",10,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"CONTA"    ,"TRB1","Conta"              ,"@!",20,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New( oSection1 ,"INFO"		,"TRB1","Informa็๕es"        ,"@!",60,/*lPixel*/,/*{|| bloco-de-impressao }*/)
  
oReport:SetTotalInLine(.F.)
Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSR446   บAutor  ณMicrosiga           บ Data ณ  06/18/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportPrint(oReport)

Local oSection1 := oReport:Section(1)
Local oBreak
Local cIndex	:= ''
Local cChave    := "B0I_IDPAI"

B0I->(dbSetOrder(4))
cIndex	:= B0I->(IndexKey())

//Insere no Titulo do relat๓rio informa็๕es de conversใo da moeda
oReport:SetTitle( oReport:Title())
//
// Montagem da query de SELECT 
//        
If Select('TRB1') <> 0
	DbSelectArea('TRB1')                        
	DbCloseArea()
EndIf	
cSql	:= "SELECT B0I_ID ID, B0I_TPREG TPREG, B0I_IDPAI IDPAI, B0I_VALOR VALOR, B0I_CST CST, B0I_VDEGER VDEGER, "
cSql	+= "B0I_VDEESP VDEESP, B0I_ALQPIS ALQPIS, B0I_ALQCOF ALQCOF, B0I_NATREC NATREC, B0I_CNATRE CNATRE, B0I_GRPNAT GRPNAT, "
cSql	+= "B0I_DTFIMN DTFIMN, B0I_IDCMP IDCMP, B0I_BLOCOI BLOCOI, B0I_CONTA CONTA, B0I_INFO INFO  "
cSql	+= "FROM "+RetSqlName('B0I')+' B0I '
cSql	+= "WHERE B0I.D_E_L_E_T_ = ' ' "

While '+' $ cIndex
	cIndex := Stuff(cIndex, At('+', cIndex), 1, ',' )
EndDo
cSql	+= "ORDER BY "+cIndex
cSql := ChangeQuery(cSql)

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB1",.F.,.T.)
TcSetField("TRB1","DTFIMN","D",8,0)
TcSetField("TRB1","VALOR","N",16,2)
TcSetField("TRB1","VDEGER","N",16,2)
TcSetField("TRB1","VDEESP","N",16,2)
TcSetField("TRB1","ALQPIS","N",5,2)
TcSetField("TRB1","ALQCOF","N",5,2)

If TRB1->(EoF())
	MsgInfo(' Nใo hแ dados para exibi็ใo. ')
	TRB1->( dbCloseArea() )
	Return
EndIf
ProcRegua(TRB1->(RecCount()))
TRB1->(dbGoTop())
While !TRB1->(EoF())
	IncProc()
	oSection1:Cell("ID"  ):SetBlock({|| ("TRB1")->(ID)   })
	oSection1:Cell("TPREG" ):SetBlock({|| ("TRB1")->(TPREG)  })
	oSection1:Cell("CST"  ):SetBlock({|| ("TRB1")->(CST)   })
	oSection1:Cell("VALOR"):SetBlock({|| ("TRB1")->(VALOR) })
	oSection1:Cell("VDEGER"):SetBlock({|| ("TRB1")->(VDEGER) })
	oSection1:Cell("VDEESP"  ):SetBlock({|| ("TRB1")->(VDEESP)   })
	oSection1:Cell("ALQPIS" ):SetBlock({|| ("TRB1")->(ALQPIS)  })
	oSection1:Cell("ALQCOF"  ):SetBlock({|| ("TRB1")->(ALQCOF)   })
	oSection1:Cell("BLOCOI"):SetBlock({|| ("TRB1")->(BLOCOI) })
	oSection1:Cell("NATREC"):SetBlock({|| ("TRB1")->(NATREC) })
	oSection1:Cell("CNATRE"  ):SetBlock({|| ("TRB1")->(CNATRE)   })
	oSection1:Cell("GRPNAT" ):SetBlock({|| ("TRB1")->(GRPNAT)  })
	oSection1:Cell("DTFIMN"  ):SetBlock({|| ("TRB1")->(DTFIMN)   })
	oSection1:Cell("CONTA"):SetBlock({|| ("TRB1")->(CONTA) })
	oSection1:Cell("INFO"):SetBlock({|| ("TRB1")->(INFO) })

	TRB1->(dbSkip())
EndDo

//oBreak := TRBreak():New ( oSection1 , oSection1:Cell("IDPAI") , OemToAnsi('TOTAL RELATORIO'))//+Str(oSection1:Cell("N3_TXDEPR1"):GetValue(),8,2), )

TRFunction():New ( oSection1:Cell("VALOR")  , , "SUM" ,  oBreak , , , , .F. ,  )
TRFunction():New ( oSection1:Cell("VDEGER") , , "SUM" , oBreak , , , , .F. ,  )
TRFunction():New ( oSection1:Cell("VDEESP" ) , , "SUM" , oBreak , , , , .F. ,  )
//oReport:SetTotalInLine(.F.)

oSection1:Print()

TRB1->(dbCloseArea())

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณ CriaSX1   ณ Autor ณ TOTVS PLS		     ณ Data ณ 15.10.12 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Atualiza SX1                                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CriaSX1()

LOCAL aRegs	 :=	{}

aadd(aRegs,{cPerg,"01","Conta Contแbil De?"				,"","","mv_ch1","C",20,0,0,"G","","mv_par01",""       		,"","","","",""       	,"","","","",""         	,"","","","","","","","","","","","","","CT1",""})
aadd(aRegs,{cPerg,"02","Conta Contแbil At้?"			,"","","mv_ch2","C",20,0,0,"G","","mv_par02",""       		,"","","","",""       	,"","","","",""         	,"","","","","","","","","","","","","","CT1",""})

PlsVldPerg( aRegs )

Return
