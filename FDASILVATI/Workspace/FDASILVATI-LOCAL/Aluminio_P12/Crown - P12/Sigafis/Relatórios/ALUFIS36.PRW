#include "protheus.ch"
#INCLUDE "rwmake.ch"  
#INCLUDE "TOTVS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ALUFIS36 ³ Autor ³ Ricardo Lima                  ³ Data ³ 19/05/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ RELATORIO DE NOTAS FISCAIS DO LIVRO FISCAL, Chamado: 343668        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Utilizado pelo Financeiro                				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Bruno Silva ³30/08/16³352937 ³retirar os itens de doc de origem                ³±±
±±³            ³        ³       ³retirando duplicidade das outras informaçoes.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³01/11/16³355435 ³retirar os itens em duplicidade.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³11/11/16³354001 ³Incluido a Coluna de Estoque.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³31/05/17³364151 ³ Adequacao do relatorio                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function ALUFIS36()

Local oReport

 MontaPerg()
 Pergunte("ALUFIS36",.F.)

 oReport := ReportDef()	
 oReport:PrintDialog()	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          ºAutor  ³                    º Data ³  19/05/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportDef()

Local oReport
Local oSection
Local oCell  
public oBreak

oReport := TReport():New("ALUFIS36","Relacao de Notas Fiscais - Livro Fiscal","ALUFIS36",{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir a relacao das Notas Fiscais com Base no Livro Fiscal conforme os parametros solicitados.")
oReport:SetDevice(4) // ABRE COM A SELECAO DE GERAR EM PLANILHA
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

oSection := TRSection():New(oReport,OemToAnsi("Notas Fiscais - Livros Fiscais"),{"SF3","SFT","SA1"},{"Data Entrada"})

TRCell():New(oSection,"F3_FILIAL","F3")
TRCell():New(oSection,"F3_ENTRADA","F3",/*nome campo*/,/*Picture*/,/*tamanho*/,/*lPixel*/,/*CodeBlock*/,"LEFT",.T.,"LEFT",,,.T.)
TRCell():New(oSection,"F3_EMISSAO","F3")
//TRCell():New(oSection,"F3_ESPECIE","F3")
TRCell():New(oSection,"F3_NFISCAL","F3")
TRCell():New(oSection,"F3_SERIE","F3")
//TRCell():New(oSection,"F3_CLIEFOR","F3")
//TRCell():New(oSection,"F3_LOJA","F3")
TRCell():New(oSection,"NOME",/*tabela*/,"Razão Social")
TRCell():New(oSection,"CNPJ",/*tabela*/,"CNPJ","@R 99.999.999/9999-99")
//TRCell():New(oSection,"IE",/*tabela*/,"Ins.Estadual","@!")
TRCell():New(oSection,"F3_CFO","F3")
TRCell():New(oSection,"F3_ESTADO","F3")
TRCell():New(oSection,"F3_VALCONT","F3") 
TRCell():New(oSection,"F3_BASEICM","F3") 
TRCell():New(oSection,"F3_VALICM","F3")
TRCell():New(oSection,"F3_ALIQICM","F3") 
//TRCell():New(oSection,"F3_ISENICM","F3") 
//TRCell():New(oSection,"F3_OUTRICM","F3") 
TRCell():New(oSection,"F3_BASEIPI","F3") 
TRCell():New(oSection,"F3_VALIPI","F3")
//TRCell():New(oSection,"F3_ISENIPI","F3") 
//TRCell():New(oSection,"F3_OUTRIPI","F3") 
//TRCell():New(oSection,"F3_IPIOBS","F3")
//TRCell():New(oSection,"F3_OBSICM","F3") 
TRCell():New(oSection,"F3_ICMSCOM","F3") 
TRCell():New(oSection,"F3_ICMSRET","F3") 
TRCell():New(oSection,"F3_OBSERV","F3")
//TRCell():New(oSection,"F3_DTCANC","F3")
//TRCell():New(oSection,"MONITOR","F3") 
//TRCell():New(oSection,"FT_CHVNFE","F3",/*nome campo*/,"@!") 
//TRCell():New(oSection,"F3_IDENTFT","F3")   
TRCell():New(oSection,"FT_ESTOQUE","F3")
TRCell():New(oSection,"E2_VENCREA","F3")

	// QUEBRA DE PAGINA E TOTALIZADORES
	oBreak := TRBreak():New(oSection,oSection:Cell("F3_FILIAL"),"S",.F.)
	TRFunction():New(oSection:Cell("F3_VALCONT"),NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)
	TRFunction():New(oSection:Cell("F3_VALICM") ,NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)
	TRFunction():New(oSection:Cell("F3_VALIPI") ,NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)

Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          ºAutor  ³                    º Data ³  19/05/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PrintReport(oReport)


Local oSection := oReport:Section(1)
Local nOrdem   := oReport:Section(1):GetOrder() 
Local cAliasTop := "F3"
Local cTpMov   := 'S'
Local cOrdSql  := '' 
Local _cretxml := {}

oSection:Init() 

 ndvc := oReport:NDevice
  
 IF MV_PAR05 = 1
  cTpMov := 'S'
  cOrdSql := 'F3_EMISSAO, F3_NFISCAL, F3_IDENTFT'
 ELSE
  cTpMov := 'E'
  cOrdSql := 'F3_ENTRADA, F3_NFISCAL, F3_IDENTFT'
 ENDIF

  BeginSql Alias cAliasTop

  Column F3_EMISSAO as Date
  Column F3_ENTRADA as Date
  Column F3_DTCANC  as Date
  Column E2_VENCREA as Date     
  
  	SELECT F3_FILIAL, F3_ENTRADA, F3_ESPECIE, F3_EMISSAO, F3_NFISCAL, F3_SERIE, FT_TIPO, F3_CLIEFOR, F3_LOJA, F3_CFO, F3_ESTADO, F3_VALCONT, F3_BASEICM, F3_VALICM, F3_ALIQICM, F3_ISENICM, F3_OUTRICM, F3_BASEIPI, F3_VALIPI, F3_ISENIPI, F3_OUTRIPI, F3_IPIOBS, F3_OBSICM, F3_ICMSCOM, F3_ICMSRET, F3_OBSERV, F3_DTCANC, F3_CHVNFE, FT_CHVNFE, FT_ESTOQUE, F3_IDENTFT, NVL(E2_VENCREA,' ') E2_VENCREA
  	FROM %table:SF3% F3
	INNER JOIN %table:SFT% FT ON F3_FILIAL=FT_FILIAL AND F3_NFISCAL=FT_NFISCAL AND F3_SERIE=FT_SERIE AND F3_CLIEFOR=FT_CLIEFOR AND F3_LOJA=FT_LOJA AND F3_IDENTFT=FT_IDENTF3 AND F3_TIPO=FT_TIPO
    LEFT  JOIN %table:SE2% E2 ON E2.D_E_L_E_T_=' '   AND E2_FILIAL = F3_FILIAL AND E2_NUM = F3_NFISCAL AND E2_PREFIXO = F3_SERIE AND E2.E2_FORNECE = F3_CLIEFOR 
	WHERE F3_ENTRADA BETWEEN %EXP:DTOS(MV_PAR01)% AND %EXP:DTOS(MV_PAR02)%
	AND FT_TIPOMOV = %EXP:cTpMov%
	AND F3_FILIAL BETWEEN %EXP:MV_PAR03% AND %EXP:MV_PAR04%
	AND F3.%NotDel%
	AND FT.%NotDel%
	GROUP BY F3_FILIAL, F3_ENTRADA, F3_ESPECIE, F3_EMISSAO, F3_NFISCAL, F3_SERIE, FT_TIPO, F3_CLIEFOR, F3_LOJA, F3_CFO, F3_ESTADO, F3_VALCONT, F3_BASEICM, F3_VALICM, F3_ALIQICM, F3_ISENICM, F3_OUTRICM, F3_BASEIPI, F3_VALIPI, F3_ISENIPI, F3_OUTRIPI, F3_IPIOBS, F3_OBSICM, F3_ICMSCOM, F3_ICMSRET, F3_OBSERV,  F3_DTCANC, F3_CHVNFE, FT_CHVNFE, FT_ESTOQUE, F3_IDENTFT, E2_VENCREA
	ORDER BY %EXP:cOrdSql%
  
  EndSql

oReport:SetMeter(RecCount())
 //FT_NFORI, FT_SERORI   - retirado devido ao chamado - 352937
 //FT.FT_ESTOQUE, ,FT.FT_ESTOQUE - Ricardo Lima - 01/11/16
While !(cAliasTop)->(Eof())		

  If oReport:Cancel()		
    Exit	
  EndIf		
 	
 	IF (cAliasTop)->FT_TIPO $ 'D|B'
 	 IF MV_PAR05 = 1
 	  	   
 	   oSection:Cell("NOME"):SetValue(Posicione("SA2",1,xFilial("SA2")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A2_NOME"))
 	   oSection:Cell("CNPJ"):SetValue(Posicione("SA2",1,xFilial("SA2")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A2_CGC")) 	   
 	   //oSection:Cell("IE")  :SetValue(Posicione("SA2",1,xFilial("SA2")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A2_INSCR"))
 	   
 	 ELSEIF MV_PAR05 = 2
 	   
 	   oSection:Cell("NOME"):SetValue(Posicione("SA1",1,xFilial("SA1")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A1_NOME"))
 	   oSection:Cell("CNPJ"):SetValue(Posicione("SA1",1,xFilial("SA1")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A1_CGC"))
 	   //oSection:Cell("IE")  :SetValue(Posicione("SA1",1,xFilial("SA1")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A1_INSCR"))
 	   
 	 ENDIF
 	ELSE
 	    IF MV_PAR05 = 1
 	      	     
 	     oSection:Cell("NOME"):SetValue(Posicione("SA1",1,xFilial("SA1")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A1_NOME"))
 	     oSection:Cell("CNPJ"):SetValue(Posicione("SA1",1,xFilial("SA1")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A1_CGC"))
 	     //oSection:Cell("IE")  :SetValue(Posicione("SA1",1,xFilial("SA1")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A1_INSCR"))
 	    ELSEIF MV_PAR05 = 2 	     
 	     
 	     oSection:Cell("NOME"):SetValue(Posicione("SA2",1,xFilial("SA2")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A2_NOME"))
 	     oSection:Cell("CNPJ"):SetValue(Posicione("SA2",1,xFilial("SA2")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A2_CGC"))
 	     //oSection:Cell("IE")  :SetValue(Posicione("SA2",1,xFilial("SA2")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A2_INSCR"))
 	    ENDIF
 	ENDIF
 	 	
 	//_cretxml := RetStSf( (cAliasTop)->F3_SERIE + (cAliasTop)->F3_NFISCAL , (cAliasTop)->F3_CLIEFOR + (cAliasTop)->F3_LOJA , cTpMov , (cAliasTop)->F3_EMISSAO , (cAliasTop)->F3_FILIAL )
 	//oSection:Cell("MONITOR"):SetValue( _cretxml[1,1] ) 
 	
 		  
 		oSection:Cell("F3_VALCONT"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_VALCONT,0) )
 		oSection:Cell("F3_BASEICM"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_BASEICM,0) )
 		oSection:Cell("F3_VALICM") :SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_VALICM ,0) )
 		oSection:Cell("F3_ALIQICM"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_ALIQICM,0) )
 		//oSection:Cell("F3_ISENICM"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_ISENICM,0) )
 		//oSection:Cell("F3_OUTRICM"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_OUTRICM,0) )
 		oSection:Cell("F3_BASEIPI"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_BASEIPI,0) )
 		oSection:Cell("F3_VALIPI") :SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_VALIPI ,0) )
 		//oSection:Cell("F3_ISENIPI"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_ISENIPI,0) )
 		//oSection:Cell("F3_OUTRIPI"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_OUTRIPI,0) )
 		//oSection:Cell("F3_IPIOBS") :SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_IPIOBS ,0) )
 		//oSection:Cell("F3_OBSICM") :SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_OBSICM ,0) )
 		oSection:Cell("F3_ICMSCOM"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_ICMSCOM,0) )
 		oSection:Cell("F3_ICMSRET"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_ICMSRET,0) )
 	
 	  	
  oSection:PrintLine()
  
  oBreak:SetTitle('Total')	

  DbSelectArea(cAliasTop)	
  DbSkip()		
			
oReport:IncMeter()


End

oSection:Finish()

DbSelectArea(cAliasTop)	
DbCloseArea()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³MontaPerg º Autor ³ RICARDO LIMA       º Data ³  19/05/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ CRIA CONJUNTO DE PARAMETROS                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa Auxiliar                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MontaPerg() 
                                 
Private bValid:=Nil 
Private cF3	:=Nil
Private cSXG	:=Nil
Private cPyme	:=Nil
Private cPerg := "ALUFIS36"

	PutSx1(cPerg,'01','Entrada De ?','Entrada De ?','Entrada De ?','mv_ch1','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR01')
	PutSx1(cPerg,'02','Entrada Ate?','Entrada Ate?','Entrada Ate?','mv_ch2','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR02') 
	PutSx1(cPerg,'03','Filial De  ?','Filial De  ?','Filial De  ?','mv_ch3','C',2,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR03')
	PutSx1(cPerg,'04','Filial Ate ?','Filial Ate ?','Filial Ate ?','mv_ch4','C',2,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR04')
	PutSx1(cPerg,'05','Tipo NF ?'   ,'Tipo NF ?'   ,'Tipo NF ?'   ,'mv_ch5','C',1,0,1,'C',bValid,cF3,cSXG,cPyme,'MV_PAR05',"Saida",,,,"Entrada",,)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RetStSf   º Autor: Ricardo Lima               º Data: 19/05/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina de Retorno do Sefaz                                       º±±
±±º          ³                                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC FUNCTION RetStSf(NF1,NF2,NF3,NF4,NF5)

Local _cRet := {}
Local _aFiliais := {}
Local _aAreaSM0 := SM0->(GetArea())

Local _aMsg    := {}
Local _lOk     := .T.
Local _nTpNF   := MV_PAR07
Local _cURL    := Alltrim(PadR(GetNewPar("MV_SPEDURL","http://"),250))
Local _cTipo   := ""
Local _oOk     := LoadBitMap(GetResources(), "ENABLE")
Local _oNo     := LoadBitMap(GetResources(), "DISABLE")
Local _oWS
Local _oRetorno

Private _aListBox:= {}

//Obtem o codigo das entidades das filiais solicitadas
dbSelectArea("SM0")
dbSetOrder(1)
SM0->(dbGoTop())
dbSeek(cEmpAnt)
While SM0->(!Eof()) .AND. SM0->M0_CODIGO == cEmpAnt
	If SM0->M0_CODFIL >= NF5 .AND. SM0->M0_CODFIL <= NF5 .AND. SM0->M0_CODIGO + SM0->M0_CODFIL <> "0103"
		dbSelectArea("SX2")
		dbSetOrder(1)
		If dbSeek("PC5")
			dbSelectArea("PC5")
			dbSetOrder(1)
			If dbSeek( xFilial("PC5") + SM0->M0_CODFIL )
				aAdd(_aFiliais,{ SM0->M0_CODFIL , PC5_ID_EMP , Alltrim(SM0->M0_FILIAL) })
			Else
				Aviso( "SPED" , "Identificador TSS não localizado no cadastro (Tabela PC5). As notas fiscais da filial " + Alltrim(SM0->M0_FILIAL) + " serão desconsideradas!!!" , {"Ok"} )
			EndIf
		Else
			If SM0->M0_CODIGO + SM0->M0_CODFIL == "0101"
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000003" , Alltrim(SM0->M0_FILIAL) })
			ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0102"
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000001" , Alltrim(SM0->M0_FILIAL) })
			ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0104"
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000005" , Alltrim(SM0->M0_FILIAL) })
			ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0301"
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000002" , Alltrim(SM0->M0_FILIAL) })		
			ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0302"		
				aAdd(_aFiliais,{ SM0->M0_CODFIL , "000006" , Alltrim(SM0->M0_FILIAL) })
			EndIf
		EndIf
	EndIf
	dbSelectArea("SM0")
	SM0->(dbSkip())
End
RestArea(_aAreaSM0)

//WebServices
_oWS:= WSNFeSBRA():New()
_oWS:cUSERTOKEN    := "TOTVS"
_oWS:cID_ENT       := _aFiliais[1,2] 
_oWS:_URL          := AllTrim(_cURL)+"/NFeSBRA.apw"
_oWS:cIdInicial    := NF1
_oWS:cIdFinal      := NF1
_lOk := _oWS:MONITORFAIXA()
_oRetorno := _oWS:oWsMonitorFaixaResult

//Tipo da NF 
If NF3 == "E"
	_cTipo := "Entrada"
Else
	_cTipo := "Saída"
EndIf

//Valida se o TSS esta acessivel
If _lOk

	//Se a NF foi encontrada no SPED TSS
	If Len(_oRetorno:oWSMONITORNFE) > 0
		For _nX := 1 To Len(_oRetorno:oWSMONITORNFE)
	  		_aMsg := {}
	 		_oXml := _oRetorno:oWSMONITORNFE[_nX]
	 		If Type("_oXml:OWSERRO:OWSLOTENFE")<>"U"
		 		For nY := 1 To Len(	_oXml:OWSERRO:OWSLOTENFE) 				                            
	 				If _oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE<>0
		 				aadd(_aMsg,{_oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE,_oXml:OWSERRO:OWSLOTENFE[nY]:DDATALOTE,_oXml:OWSERRO:OWSLOTENFE[nY]:CHORALOTE,;
		 							_oXml:OWSERRO:OWSLOTENFE[nY]:NRECIBOSEFAZ,;
		 							_oXml:OWSERRO:OWSLOTENFE[nY]:CCODENVLOTE,PadR(_oXml:OWSERRO:OWSLOTENFE[nY]:CMSGENVLOTE,50),;
		 							_oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETRECIBO,PadR(_oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETRECIBO,50),;
		 							_oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETNFE,PadR(_oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETNFE,50)})
					EndIf
				Next nY
	 		EndIf		
	
			//Adiciona os dados no array a ListBox
		   		aadd(_aListBox,{ IIf(Empty(_oXml:cPROTOCOLO),_oNo,_oOk),;
				NF1,;
				_cTipo,;
				NF4,;
				_aFiliais[1,3],;
				IIf(_oXml:nAMBIENTE==1,"Produção","Homologação"),;
				IIf(_oXml:nMODALIDADE==1 .Or. _oXml:nMODALIDADE==4 .Or. _oXml:nModalidade==6,"Normal","Contingência"),;
				_oXml:cPROTOCOLO,;
				Alltrim(PadR(_oXml:cRECOMENDACAO,250)),;
				_oXml:cTEMPODEESPERA,;
				_oXml:nTEMPOMEDIOSEF,;
				_aMsg,;
				Iif(Len(_aMsg)>0,Alltrim(_aMsg[1,10]),"") })			
		
		Next _nX
		AADD(_cRet,{_aListBox[1,9],_aListBox[1,8]})
	Else
       	//Adiciona os dados no array _aListBox - NF nao transmitida
		aadd(_aListBox,{_oNo,;
		NF1,;
		_cTipo,;
		NF4,;
		_aFiliais[1,3],;
		"",;
		"",;
		"",;
		"Não transmitida",;
		"",;
		"",;
		_aMsg,;
		"NF não encontrada no SPED TSS"})
		
		AADD(_cRet,{_aListBox[1,9] + " ou " + _aListBox[1,13],_aListBox[1,8]})
    EndIf
else
EndIf

RETURN(_cRet)