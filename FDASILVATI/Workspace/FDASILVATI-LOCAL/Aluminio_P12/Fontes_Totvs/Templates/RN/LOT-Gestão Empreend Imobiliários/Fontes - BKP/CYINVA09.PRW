#Include "RWMAKE.CH" 
#include "TOPCONN.CH"              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCYINVA09  บAutor  ณMauricio Canalle    บ Data ณ  03/04/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLiberacao de proposta bloqueada. Criacao do No. de contrato บฑฑ
ฑฑบ          ณe geracao das parcelas no financeiro (SE1)                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7 - Cia City                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function CYINVA09()

Local cQry

ChkTemplate("LOT")

Private cPadrao	:= 	"002"
Private cLote		:= 	"1020"
Private nTotal		:= 	0
Private nHdlPrv 	:= 	0
Private cArquivo	:= 	""
Private lHead 		:= 	.F.
Private cCadastro := "Liberacao de Proposta"
Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
                      {"Visualizar","T_VISA09",0,2},;
                      {"Liberacao","T_LIBA09",0,3} }
Private cMarca := GetMark(), _aCampos := {}, _aStru := {} , _cGrpPart := ""

// As variaveis abaixo sao usadas na visualizacao (CYINVA05)
Private _nPrice, _cPrefixo := "", _aValConj := {}, oSolid, aSolid := {}, cSolid
Private oDlg, oFolder, aTitles := {"&Geral","&Parcelas"}
Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecTemplate
Private aHeader := {}, aCols := {},  aStatus := {"Proposta","Proposta Bloqueada","Contrato Gerado","Proposta Cancelada","Contrato Encerrado"}
Private nOpca := 0, _NVLRPRICE := 0
Private lRefresh := .T., _nValTotal := 0
Private cProposta, cStatus, cContrato, dVenda, dEntrega, cLojaCli := "01" , cCliente, cNomeCli := ""
Private oGetVenda, oGetEntr, oGetCli,  _nTotal := 0, oTotal, cVend, oGetVnd, cNomeVnd := ""
Private lInclui, _nValDesc := 0, _nPerDesc := 0, _nVlrLiq := 0, _lConjAlt := .F., _nValReneg := 0
Private lAltera, lExclui, lVisual, lEdita := .T., lMostra := .F., aReneg := {.F.,.F.,.F.,.F.}  


// Filtra no LEB os contratos bloqueados
cQry := "SELECT LEB_PROPOS,LEB_TITULA,LEB_LOJA,LEB_DTVEND,LEB_TOTAL,LEB_JUROS,LEB_DESC,LEB_VALDES,A1_NOME"      
cQry += " FROM "+RetSqlName("LEB")+" LEB,"+RetSqlName("SA1")+" SA1"
cQry += " WHERE LEB.D_E_L_E_T_ <> '*' AND LEB_FILIAL = '"+xFilial("LEB")+"'"
cQry += " AND A1_COD = LEB_TITULA AND A1_LOJA = LEB_LOJA AND SA1.D_E_L_E_T_ <> '*'"
cQry += " AND LEB_STATUS = '2'"  // proposta bloqueada
cQry += " ORDER BY LEB_PROPOS"

cQry := ChangeQuery(cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "SQL", .F., .T.)

// Cria o temporario para usar no MarkBrowse
AADD(_astru,{"Z5_OK","C",2,0})
AADD(_astru,{"LEB_PROPOS","C",6,0,})
AADD(_astru,{"LEB_TITULA","C",6,0})
AADD(_astru,{"LEB_LOJA","C",2,0})
AADD(_astru,{"LEB_DTVEND","D",8,0})
AADD(_astru,{"LEB_TOTAL","N",14,2})
AADD(_astru,{"LEB_JUROS","N",6,2}) 
AADD(_astru,{"LEB_DESC","N",6,2})
AADD(_astru,{"LEB_VALDES","N",14,2})
AADD(_astru,{"A1_NOME","C",30,0})
_carq:=Criatrab(_astru,.T.)
DbUseArea(.T.,,_carq,"TRB")
                                             
// Carrega o TRB com os dados vindos da Query. O markbrowse nao funciona direto sobre
// o resultado da query. Eh necessario carregar um arq. temporario.
dbSelectArea("SQL")  
SQL->(DbGoTop())
While !SQL->(Eof())
   RecLock("TRB",.T.)
   TRB->LEB_PROPOS	:= SQL->LEB_PROPOS
   TRB->LEB_TITULA	:= SQL->LEB_TITULA
   TRB->LEB_LOJA		:= SQL->LEB_LOJA
   TRB->LEB_DTVEND	:= stod(SQL->LEB_DTVEND)
   TRB->LEB_TOTAL	:= SQL->LEB_TOTAL
   TRB->LEB_JUROS	:= SQL->LEB_JUROS
   TRB->LEB_DESC		:= SQL->LEB_DESC
   TRB->LEB_VALDES	:= SQL->LEB_VALDES
   TRB->A1_NOME		:= SQL->A1_NOME
   TRB->(MsunLock())
   SQL->(DbSkip())
End                     

SQL->(DbCloseArea())
                  
// Define as colunas do markbrowse baseado no TRB
AADD(_aCampos,{"Z5_OK","",""})
AADD(_aCampos,{"LEB_PROPOS","","Proposta"})
AADD(_aCampos,{"A1_NOME","","Nome"})
AADD(_aCampos,{"LEB_TITULA","","Comprador"})
AADD(_aCampos,{"LEB_LOJA","","Loja"})
AADD(_aCampos,{"LEB_DTVEND","","Dt. Venda"})
AADD(_aCampos,{"LEB_TOTAL","","Valor","@e 999,999,999.99"})
AADD(_aCampos,{"LEB_DESC"	,"","% Descto","@e 999.99"})
AADD(_aCampos,{"LEB_VALDES"	,"","Vlr Descto","@e 999,999,999.99"})
                                   
DbSelectArea("TRB")      
TRB->(DbGoTop())               
MarkBrowse("TRB","Z5_OK","",_aCampos,,cMarca)

TRB->(DbCloseArea())
Return NIL
                      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLIBA09    บAutor  ณMauricio Canalle    บ Data ณ  04/04/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava a flag de contrato LEB_STATUS = 3                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7 - Cia City                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function LIBA09()
Local aArea := GetArea(), cContrato
Local _j := 0

If MsgYesNo("Deseja liberar as propostas marcadas e transforma-las em contrato?")
	DbSelectArea("TRB")
	TRB->(DbGoTop())
	While !TRB->(Eof())
		If LEB->(DbSeek(xFilial("LEB")+TRB->LEB_PROPOS))
			If TRB->Z5_OK == cMarca						
			    If !ImovelOK() 
			       Return 
			    Endif
			    
				//Status do Imovel
				DbSelectArea("LEC")
				DbSetOrder(1)
				DbSeek(xFilial("LEC")+LEB->LEB_PROPOS)
				While !EOF() .AND. LEC->LEC_FILIAL+LEC->LEC_PROPOS == xFilial("LEC")+LEB->LEB_PROPOS
					DbSelectArea("LE8")
					DbSetOrder(1)
					If DbSeek(xFilial("LE8")+LEC->LEC_IMOVEL)
					             
					    If Empty(_cGrpPart)
    					   _cGrpPart := LE8->LE8_PARTRE
    					Endif    
					    
						RecLock("LE8",.F.)
						LE8->LE8_STATUS  := "CA"  //Contrato Assinado
                        LE8->LE8_ARVEND := 0  //Area Vendavel    						
						MsUnLock()
			          	_nArea := LE8->LE8_AREA
			                          
					    // Abate a metragem vendida da area vendavel nos niveis 1 e 2                       
					    For _j := 1 to 2
						    LE8->(DbSetOrder(1))
						    If LE8->(DbSeek(xFilial("LE8") + Left(LEC->LEC_IMOVEL,_j)+(Space(Len(LEC->LEC_IMOVEL)-_j))))
				    		    RecLock("LE8",.F.)
				    		    LE8->LE8_ARVEND -= _nArea
				    		    LE8->(MsunLock())
     			    	    Endif	   
	    		        Next            			          	
					EndIf
					DbSelectArea("LEC")
					DbSkip()
				End				            				

				// busca o ultimo contrato
			    _cQry := "SELECT MAX(LEB_CONTRA) NCTR"
			    _cQry += " FROM "+RetSqlName("LEB")+" Z5"
			    _cQry += " WHERE Z5.D_E_L_E_T_ <> '*' AND Z5.LEB_FILIAL = '"+xFilial("LEB")+"'"   

			    _cQry := ChangeQuery(_cQry)
			    dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)                                
   
			    TRB2->(DbGoTop())                        
			    cContrato := Strzero((Val(TRB2->NCTR)+1),6) // soma 1 no contrato				                            
				
				RecLock("LEB",.F.)
    			LEB->LEB_STATUS  := "3" 	//Status da Proposta				
				LEB->LEB_CONTRA := cContrato // No. do contrato
				LEB->(MsUnLock())			
			   
			    T_CTB_002() 
			                           
                Processa( {|| GeraFin()    } , 'Gerando informacoes financeiras' )

				RecLock("TRB",.F.)
				TRB->(DbDelete())
				TRB->(MsUnLock())
				
				DbSelectArea("TRB2")
				TRB2->(DbCloseArea())
			Endif
		Endif
		TRB->(DbSkip())
	End
	
	TRB->(DbGoTop())
Endif

RestArea(aArea)
Return NIL

//Geracao das parcelas no SE1
Static Function GeraFin()
Local _nContador := 0

DbSelectArea("LF7")				
DbSetOrder(1)
DbSeek(xFilial("LF7")+LEB->LEB_PROPOS)
While !EOF() .and. LF7->LF7_FILIAL+LF7->LF7_PROPOS == xFilial("LF7")+LEB->LEB_PROPOS
 	_nContador := _nContador + 1
	LF7->(DbSkip())
EndDo

ProcRegua(_nContador)

DbSelectArea("LF7")				
LF7->(DbSetOrder(1))
LF7->(DbSeek(xFilial("LF7")+LEB->LEB_PROPOS))
While !EOF() .and. LF7->LF7_FILIAL+LF7->LF7_PROPOS == xFilial("LF7")+LEB->LEB_PROPOS
    IncProc("Proposta: "+LEB->LEB_PROPOS+"    Contrato: "+LEB->LEB_CONTRA+"    Parcela "+LF7->LF7_PARCEL)
	
	DbSelectArea("LF8")				
	LF8->(DbSetOrder(2))
	LF8->(DbSeek(xFilial("LF8")+LEB->LEB_PROPOS+SUBSTR(LF7->LF7_CNDPAG,3,2)))

	GravaSE1()

	DbSelectArea("LF7")				
	LF7->(DbSkip())
EndDo

Return 

// inclui os titulos no SE1
Static Function GravaSE1()
Local aArea := GetArea(), aTitulo := {}

// VERIFICA SE EXISTE A NATUREZA DO TITULO
dbSelectArea("SED")
SED->(DbSetOrder(1))
if !SED->(DbSeek(xFilial("SED")+"VENDA"))
	Reclock("SED",.T.)
	SED->ED_FILIAL  := xFilial("SED")
	SED->ED_CODIGO  := "VENDA"
	SED->ED_DESCRIC := "VENDA DE CONTRATO"
	SED->(MsUnlock())	
EndIf

// VERIFICA SE EXISTE O TIPO DE TITULO
SX5->(DbSetOrder(1))	
If !SX5->(DbSeek(xfilial("SX5")+"05"+Iif(Empty(LF7->LF7_TIPO),"CH",LF7->LF7_TIPO)))		
	_cX5_DESCRI := "A DEFINIR"

	SX5->(DbSetOrder(1))	
	If SX5->(DbSeek(xfilial("SX5")+"24"+Iif(Empty(LF7->LF7_TIPO),"CH",LF7->LF7_TIPO)))
		_cX5_DESCRI := SX5->X5_DESCRI
	EndIf
	
    Reclock("SX5",.T.)
    SX5->X5_FILIAL := xfilial("SX5")
	SX5->X5_TABELA := "05"
	SX5->X5_CHAVE  := Iif(Empty(LF7->LF7_TIPO),"CH",LF7->LF7_TIPO)
	SX5->X5_DESCRI := _cX5_DESCRI
	SX5->(MsUnlock())
EndIf
	
lMsErroAuto := .F.

// CAMPOS FIXOS PARA TODOS OS TITULOS
Aadd(aTitulo,{"E1_FILIAL" 		,xFilial("SE1")			,Nil})
Aadd(aTitulo,{"E1_PREFIXO"		,LF7->LF7_PREFIX 		,Nil})
Aadd(aTitulo,{"E1_NUM"    		,LEB->LEB_CONTRA		,Nil})
Aadd(aTitulo,{"E1_PARCELA"		,LF7->LF7_PARCEL		,Nil})
Aadd(aTitulo,{"E1_TIPO"   		,Iif(Empty(LF7->LF7_TIPO),"CH",LF7->LF7_TIPO),Nil})
Aadd(aTitulo,{"E1_NATUREZ"		,"VENDA"				,Nil})
Aadd(aTitulo,{"E1_CLIENTE"		,LEB->LEB_TITULA		,Nil})
Aadd(aTitulo,{"E1_LOJA"   		,LEB->LEB_LOJA			,Nil})
Aadd(aTitulo,{"E1_EMISSAO"		,LEB->LEB_DTVEND		,Nil})
Aadd(aTitulo,{"E1_VENCTO" 		,LF7->LF7_VENCTO			,Nil})
Aadd(aTitulo,{"E1_VALOR"  		,LF7->LF7_VALOR			,Nil})      
Aadd(aTitulo,{"E1_HIST"   		,"Venda"				,Nil})      
Aadd(aTitulo,{"E1_VEND1"  		,LEB->LEB_VEND			,Nil})      
Aadd(aTitulo,{"E1_PORCJUR"		,(LEB->LEB_JUROS/30)	,Nil})      
Aadd(aTitulo,{"E1_CYPART" 		,_cGrpPart        		,Nil})      
Aadd(aTitulo,{"E1_CYTIPO"  		,SUBSTR(LF7->LF7_CNDPAG,3,2),Nil})      
Aadd(aTitulo,{"E1_CYCCRES" 		,LF8->LF8_RESIDU		,Nil})       
Aadd(aTitulo,{"E1_CYPRICE" 		,LF7->LF7_PRICE  		,Nil})       

DbSelectArea("SE1")
MsExecAuto({|x,y|FINA040(x,y)},aTitulo,3)  
SE1->(MsUnlock())

If lMsErroAuto = .T.
	Alert("Problema ao gerar titulo no financeiro. Titulo: " + alltrim(LEB->LEB_CONTRA) + " Parcela: " + alltrim(LF7->LF7_PARCEL))
	MostraErro()
EndIf

RestArea(aArea)

Return NIL
                                    
// Verifica se o imovel esta livre para venda
Static Function ImovelOK()
Local _lRet := .T., aArea := GetArea()
                        
DbSelectArea("LEC")
DbSetOrder(1)
DbSeek(xFilial("LEC")+LEB->LEB_PROPOS)
While !EOF() .AND. LEC->LEC_FILIAL+LEC->LEC_PROPOS == xFilial("LEC")+LEB->LEB_PROPOS
   DbSelectArea("LE8")
   DbSetOrder(1)
   If DbSeek(xFilial("LE8")+LEC->LEC_IMOVEL)
      If LE8->LE8_STATUS <> "LV" .and. LE8->LE8_STATUS <> "RE"
         MsgBox("O imovel "+LE8->LE8_COD+" ja foi vendido. Verifique. (Proposta "+LEC->LEC_PROPOS+")","ATENCAO","ALERT")
         _lRet := .F.
      Endif
   Endif
   LEC->(DbSkip())
End   	 			
                                       
RestArea(aArea)
Return _lRet
                      
// Visualizacao da tela de proposta
Template Function VISA09()
//Local aArea := GetArea()

DbSelectArea("LEB")
DbSetOrder(1)
LEB->(DbSeek(xFilial("LEB")+TRB->LEB_PROPOS))

T_SCRVENDA(4)  // CYINVA05           


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CTB_002  บAutor  ณMicrosiga           บ Data ณ  25/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function CTB_002

IF !lHead
	nHdlPrv := HeadProva( cLote , "CYINVA09", Subs( cUsuario, 7,5 ), @cArquivo )
	lHead := .T.
EndIf
nTotal  += DetProva( nHdlPrv , cPadrao , "CYINVA09", cLote )

Return

RestArea(aArea)

Return NIL
