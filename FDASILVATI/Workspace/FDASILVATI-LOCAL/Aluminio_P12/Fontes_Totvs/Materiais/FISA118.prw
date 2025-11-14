#Include 'Protheus.ch'
#Include 'FISA118.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReProc118    ºAutor  ³Henrique Pereira º Data ³  02/03/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Reprocessamento da tabela CFF para notas que ainda não      º±±
±±º          ³possuem a tabela CFF populada e estão no renge de notas     º±±
±±º          ³selecionados via parâmetros desta rotina                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FISA118()
Local cTitulo   := STR0001
Local nOpc      := 0
Local cDatade   := ""
Local cDataAte  := ""
Local cNfDe     := ""
Local cNfAte    := ""
Local cSerDe    := ""
Local cSerAte   := ""
Local cPerg	  := "MTACFF"
Local aFilial   := {}
Local nX		  := 0
Local lSelFil   := .F.
Local aAreaSM0 := {}

AjustaSX1()

While .t.
   DEFINE MSDIALOG oDlg TITLE OemtoAnsi(cTitulo) FROM  165,145 TO 315,495 PIXEL OF oMainWnd
	@ 03, 10 TO 43, 165 LABEL "" OF oDlg  PIXEL
	@ 10, 15 SAY OemToAnsi(STR0002)  SIZE 150, 8 OF oDlg PIXEL
	@ 20, 15 SAY OemToAnsi(STR0003) SIZE 150, 8 OF oDlg PIXEL
	@ 30, 15 SAY OemToAnsi(STR0004)    SIZE 150, 8 OF oDlg PIXEL
	DEFINE SBUTTON FROM 50, 082 TYPE 5 ACTION (nOpc:=1,oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 50, 111 TYPE 2 ACTION (nOpc:=2,oDlg:End()) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg
  
   
   Do Case
		Case nOpc==1
			Pergunte(cPerg)
			lSelFil := (MV_PAR07 == 2) // Seleciona filiais? 1-Não / 2-SIM
			
			 If Empty(MV_PAR01) .Or. Empty(MV_PAR02)
				    MsgInfo(STR0005) 
				    nOpc :=0
			 Else 
			 	If lSelFil
			 	   aAreaSM0 := SM0->(GetArea())
			 	   aFilial := MatFilCalc(.T.)
					  For nX := 1 to Len(aFilial)
					     If aFilial[nX][1] 			     
						     If SM0->(dbSeek(cEmpAnt+aFilial[nX][2],.T.))
						     	  cFilAnt := aFilial[nX][2]	       
						         Proc118(cPerg)
						     EndIf
					     EndIf
					  Next nX
					  RestArea (aAreaSM0)
                    cFilAnt := FwCodFil()
					  SM0->(dbSeek(cEmpAnt+cFilant,.T.))
				Else
				      MsgInfo(STR0006)
				      Proc118(cPerg)
				EndIf
			 EndIf
			 
		Case nOpc==2
			EXIT
			nOpc :=0
	EndCase
    EXIT
EndDo
Return

Function Proc118()
Local cDatade   := MV_PAR01
Local cDataAte  := MV_PAR02
Local cNfDe     := MV_PAR03
Local cNfAte    := MV_PAR04
Local cSerDe    := MV_PAR05
Local cSerAte   := MV_PAR06
Local cAliasQry := "SF2"
Local cChavSF2  := ""

DbSelectArea("SF4")
DbSetOrder(1)

			BeginSql Alias cAliasQry
							
				SELECT 
					SF2.F2_DOC, SF2.F2_SERIE, SF2.F2_CLIENTE, SF2.F2_LOJA,SF2.F2_EST, SD2.D2_TES, SD2.D2_ITEM
				FROM
				%table:SF2% SF2 
				INNER JOIN %Table:SD2% SD2 ON (	SD2.D2_DOC    = SF2.F2_DOC
													AND SD2.D2_SERIE  = SF2.F2_SERIE
													AND SD2.D2_FILIAL =  %xFilial:SD2%)
				INNER JOIN %Table:SF4% SF4 ON (SF4.F4_CODIGO = SD2.D2_TES
											AND SF4.F4_FILIAL  = %xFilial:SF4% 
											AND SF4.F4_CRDACUM = '1' )
				
				WHERE
				SF2.F2_FILIAL = %xFilial:SF2% AND
				SF2.F2_EMISSAO BETWEEN %Exp:cDatade%  AND %Exp:cDataAte% AND
				SF2.F2_DOC     BETWEEN %Exp:cNfDe%          AND %Exp:cNfAte% AND
				SF2.F2_SERIE   BETWEEN %Exp:cSerDe%         AND %Exp:cSerAte% AND
				SF2.%NotDel% AND SD2.%NotDel%
				ORDER BY SD2.D2_ITEM 
				 
			EndSql
DbSelectArea(cAliasQry) 
(cAliasQry)->(DbGoTop())
While (cAliasQry)->(!EoF())     
    If SF4->(dBseek(xFilial("SF4")+(cAliasQry)->D2_TES))
		 cChavSF2 := xFilial("CFF")+(cAliasQry)->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)
		 nItNF	   := (cAliasQry)->D2_ITEM
		 FisGrvCFF(nil,cChavSF2,nItNF)	     
    EndIf    
	(cAliasQry)->(dbSkip())	 
EndDo

DbSelectArea("SF4")
SF4->(DbCloseArea())
(cAliasQry)->(DbCloseArea())
MsgInfo(STR0007)
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1 ³ Autor ³ Nereu Humberto Jr     ³ Data ³16.02.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria as perguntas necesarias para o programa                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()
Local aHelpPor := {}  
Local aHelpEng := {}  
Local aHelpSpa := {} 


Aadd( aHelpPor, "Data de Emissão Inicial a ser considerada" )
aHelpEng := aHelpSpa := aHelpPor
PutSx1( "MTACFF","01","Data Inicial de Emissao","Data Inicial de Emissao","Data Inicial de Emissao","mv_ch1",;
"D",8,0,0,"G","","","","","mv_par01","Item001","Item001","Item001","","","","","","","","","","","","","",;
aHelpPor,aHelpEng,aHelpSpa)
PutSX1Help("P.MTACFF01.", aHelpPor, aHelpEng, aHelpSpa) 

aHelpPor :={} 
aHelpEng :={} 
aHelpSpa :={}

Aadd( aHelpPor, "Data de Emissão Fianal a ser considerada" )
aHelpEng := aHelpSpa := aHelpPor
PutSx1( "MTACFF","02","Data Final de Emissao","Data Final de Emissao","Data Final de Emissao","mv_ch2",;
"D",8,0,0,"G","","","","","mv_par02","Item002","Item002","Item002","","","","","","","","","","","","","",;
aHelpPor,aHelpEng,aHelpSpa)
PutSX1Help("P.MTACFF02.", aHelpPor, aHelpEng, aHelpSpa) 

aHelpPor :={} 
aHelpEng :={} 
aHelpSpa :={}

Aadd( aHelpPor, "Numero da nota fiscal de inicio a ser considerada" )
aHelpEng := aHelpSpa := aHelpPor
PutSx1( "MTACFF","03","Nota De?","Nota De?","Nota De?","mv_ch3",;
"C",9,0,0,"G","","","","","mv_par03","Item003","Item003","Item003","","","","","","","","","","","","","",;
aHelpPor,aHelpEng,aHelpSpa)
PutSX1Help("P.MTACFF03.", aHelpPor, aHelpEng, aHelpSpa) 

aHelpPor :={} 
aHelpEng :={} 
aHelpSpa :={}

Aadd( aHelpPor, "Numero da nota fiscal final a ser considerada" )
aHelpEng := aHelpSpa := aHelpPor
PutSx1( "MTACFF","04","Nota Até?","Nota Até","Nota Até","mv_ch4",;
"C",9,0,0,"G","","","","","mv_par04","Item004","Item004","Item004","","","","","","","","","","","","","",;
aHelpPor,aHelpEng,aHelpSpa)
PutSX1Help("P.MTACFF04.", aHelpPor, aHelpEng, aHelpSpa) 

aHelpPor :={} 
aHelpEng :={} 
aHelpSpa :={}

Aadd( aHelpPor, "Serie inicial a ser considerada" )
aHelpEng := aHelpSpa := aHelpPor
PutSx1( "MTACFF","05","Série de?","Série de?","Série de?","mv_ch5",;
"C",9,0,0,"G","","","","","mv_par05","Item005","Item005","Item005","","","","","","","","","","","","","",;
aHelpPor,aHelpEng,aHelpSpa)
PutSX1Help("P.MTACFF05.", aHelpPor, aHelpEng, aHelpSpa) 

aHelpPor :={} 
aHelpEng :={} 
aHelpSpa :={}

Aadd( aHelpPor, "Serie Final a ser considerada" )
aHelpEng := aHelpSpa := aHelpPor
PutSx1( "MTACFF","06","Série Até?","Série Até?","Série Até?","mv_ch6",;
"C",9,0,0,"G","","","","","mv_par06","Item006","Item006","Item006","","","","","","","","","","","","","",;
aHelpPor,aHelpEng,aHelpSpa)
PutSX1Help("P.MTACFF06.", aHelpPor, aHelpEng, aHelpSpa) 

aHelpPor :={} 
aHelpEng :={} 
aHelpSpa :={}

Aadd( aHelpPor, "Selecionar as filaiais para reprocessamento?" )
Aadd( aHelpPor, "Caso não selecione, será reprocessado apenas a filial corrente?" )
aHelpEng := aHelpSpa := aHelpPor
PutSx1( "MTACFF","07","Seleciona Filiais?","Seleciona Filiais?","Seleciona Filiais?","mv_ch7",;
"C",1,0,0,"C","","","","","mv_par07","1-Não","1-Não","1-Não","2-Sim","2-Sim","2-Sim","","","","","","","","","","",;
aHelpPor,aHelpEng,aHelpSpa)
PutSX1Help("P.MTACFF07.", aHelpPor, aHelpEng, aHelpSpa) 

aHelpPor :={} 
aHelpEng :={} 
aHelpSpa :={}

Return

