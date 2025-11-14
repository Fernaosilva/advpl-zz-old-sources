#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "Report.ch"

#DEFINE IDLETIME	20

STATIC __lConOutR	:= FindFunction( "CONOUTR" )
STATIC lDebug		:=	.F.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBCTKJOB ºAutor  ³Eduardo.FLima       º Data ³  13/04/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBCTKJOB(aParams)
Local cEmpresa	:=	aParams[1]
Local cFilProc	:=	aParams[2]
Local lRet := .T.
Local cQuery := ""
Local cQueryAbc := ""
Local nI := 0
Local nPos := 0
Local lAchou := .F.
Local cHist := ""
Local cQuery2 := ""
Local cTab2 := ""
Local lHead	   := .F.				
LOCAL nHdlPrv	:= 0
Local aDiario := {} 
LOCAL cArquivo
LOCAL cLote
LOCAL cRotina
LOCAL cPadrao
LOCAL cArq
LOCAL nRecArq 
LOCAL nRecCTab
LOCAL nRecCTK
LOCAL nTotal	:= 0
Local cFunNull :=""     
Private cSeqChave  := aParams[5]

/*
 * Tratamento da função de nulo do banco de dados que está sendo utilizado para a aplicação.
 */                                                                                                          
PutGlbValue( cEmpresa+cFilProc+"JABC" ,	 (dtos(MSdate())+cEmpresa+cFilProc))
RpcSetType( 3 )
RpcSetEnv( cEmpresa, cFilProc,,,'CTB' )	

If TcGetDb() $ "INFORMIX*ORACLE"
	cFunNull := "NVL"
ElseIf TcGetDb() $ "DB2*POSTGRES"  .OR. ( TcGetDb() == "DB2/400" .And. Upper(TcSrvType()) == "ISERIES" )
	cFunNull := "COALESCE"
Else
	cFunNull := "ISNULL"
EndIf                                      
TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"Versão 28/04/2015 12:00")
If !TcCanOpen("XAB"+cEmpAnt)
	Conout("Filial" + cEmpAnt+cFilAnt+ "|"+"A tabela XAB sera criada!")
	CRIAXAB()
	IncluiReg(cEmpAnt+cFilAnt,Dtos(MSDate()),1)	
Endif 
Refaz()	
RpcClearEnv()
PutGlbValue( cEmpAnt+cFilAnt+"JABC" ,	 "")
return()

	

	

	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBSLDJOB ºAutor  ³Microsiga           º Data ³  xx/xx/xx   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function Refaz()     

Local cQuery := ""
Local cFunNull :=""
Local lHead	   := .F.				
LOCAL nHdlPrv	:= 0
Local aDiario := {} 
LOCAL cArquivo
LOCAL cLote
LOCAL cRotina
LOCAL cPadrao
LOCAL cArq
LOCAL nRecArq 
LOCAL nRecCTab
LOCAL nRecCTK
LOCAL nTotal	:= 0                                            
Local dDataSav :=dDatabase
LOCAL nDias		:= SuperGetMV( "MV_XABCJOB" , .F. , 4 )
Local cSeqCtk := ""
Local cVlsctk :=""
Local n               
LOCAL ABkp :={}
                                                                             


If TcGetDb() $ "INFORMIX*ORACLE"
	cFunNull := "NVL"
ElseIf TcGetDb() $ "DB2*POSTGRES"  .OR. ( TcGetDb() == "DB2/400" .And. Upper(TcSrvType()) == "ISERIES" )
	cFunNull := "COALESCE"
Else
	cFunNull := "ISNULL"
EndIf    

      
n:= 1 
TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"Verificando necessidade de contablizar ctk sem ct2 para a filial " + cEmpAnt+cFilAnt)
cQuery := "SELECT C.CTK_SEQUEN, C.CTK_TABORI CTK_TABORI, C.CTK_RECORI CTK_RECORI, MIN(C.CTK_LOTE) CTK_LOTE , MIN(C.CTK_DATA) CTK_DATA ,MIN(C.CTK_ROTINA) CTK_ROTINA,MIN(C.R_E_C_N_O_) R_E_C_N_O_,MIN(C.CTK_LP) CTK_LP " + CRLF
cQuery += "FROM " + RetSQLName("CTK") + " C (NOLOCK) " + CRLF
cQuery += "LEFT JOIN " + RetSQLName("CT2") + " F (NOLOCK) " + CRLF
cQuery += "ON C.CTK_SEQUEN = F.CT2_SEQUEN "
cQuery += "WHERE c.CTK_FILIAL = '"+cfilant+"' and "+ cFunNull +" (F.R_E_C_N_O_,0) = 0 and c.CTK_DC !='4'	"
cQuery += " And CTK_LP NOT LIKE 'Z%' "
cQuery += " And CTK_SEQUEN != '" + cSeqChave + "' And C.CTK_DATA between '" + Dtos(msDate()-nDias)  +"' and '" + Dtos(msDate()-1) +"'"

cQuery += " And C.D_E_L_E_T_ !='*'  "

cQuery += "GROUP BY C.CTK_SEQUEN, C.CTK_TABORI,C.CTK_RECORI"
cQuery := ChangeQuery(cQuery)
TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"A query de verificação da necessidade de contablilzar e : " )	
TConout("Filial" + cEmpAnt+cFilAnt+ "|"+cQuery)				                                            
TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"JOB CTBCTK TOTVS__________________________________________________" )	
cTab := GetNextAlias()
TcQuery cQuery NEW ALIAS ((cTab))
DbSelectArea((cTab))
(cTab)->(DbGoTop())        
If ((cTab)->(Eof()))   
	TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"nao encontrado nada para recontabilizar" )		
Endif 
While ((cTab)->(!Eof()))                                                                    
	TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"comecou a contabilização" )		
	cLote := ((cTab)->CTK_LOTE)
	cRotina:= ((cTab)->CTK_ROTINA)  
	cPadrao:= ((cTab)->CTK_LP) 	
	cArq:= ((cTab)->CTK_TABORI) 		
	cLp:= ((cTab)->CTK_LP) 		
	nRecArq := Val(((cTab)->CTK_RECORI))
	nRecCTab:= (cTab)->(Recno())
	nRecCTK:= ((cTab)->R_E_C_N_O_)       
	cDataCtk :=((cTab)->CTK_DATA) 		
	dDatabase:=Stod(cDataCtk)
	if AliasInDic(cArq)
		dbSelectArea(cArq)
		DbGoto(nRecArq)	
	Endif         	
	//POSICIONA NAS PRINCIPAIS TABELAS PARES, DEPENDENDO DO ALIAS ORIGEM	
	abcPosic(cRotina,cArq,cLp)      
	DbSelectArea("CTK")		                                  
	DbGoto(nRecCTK)
	While !Eof() .and.  ctk->ctk_lp ==cPadrao
		DbSelectArea("CT5")
		dbSetOrder(1)
	 	CT5->(dbSeek(xFilial("CT5")+CTK->CTK_LP+CTK->CTK_LPSEQ))          
		n:= 1 
		While TYPE(("CT5_VLR" + StrZero (n, 2 ))) <>"U"		
			If !Empty((&("CT5_VLR" + StrZero (n, 2 )))) .and. TYPE(&("CT5_VLR" + StrZero (n, 2 ))) =="U"		 
				aadd(aBkp,{ct5->(Recno()),("CT5_VLR" + StrZero (n, 2 )),(&("CT5_VLR" + StrZero (n, 2 )))})			
				RecLock("CT5",.F.)
				Replace &("CT5_VLR" + StrZero (n, 2 ))  With "Iif(IsInCallStack('CTBCTKJOB'),"+&("ALLTRIM(STR(CTK->"+("CTK_VLR" + StrZero (n, 2 ))+"))")+","+&("ALLTRIM("+("CT5_VLR" + StrZero (n, 2 ))+")")+")"
				MsUnLock()                        
			Endif 
			n++
		Enddo
		CTk->(DbSkip())
	Enddo
	if AliasInDic(cArq)
		dbSelectArea(cArq)
		DbGoto(nRecArq)	
	Endif         
	If recno(cArq) ==nRecArq        
		TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"Conseguiu posicionar no registro correto para recontabilização" )		
	Else                                                                                
		TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"Posicionou no registro errado" )			
	Endif 
	
	IF !lHead
		lHead := .T.                                              
		nHdlPrv:=HeadProva(cLote,cLp,Substr(cUsuario,7,6),@cArquivo)
	End                         		
	nTotal += DetProva(nHdlPrv,cPadrao,cRotina ,cLote)	  
	TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"teste valor" )		
	TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"Recno CTK "+ Str(nRecCTK) )		
	TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"Recno Sequencia CTK "+ ((cTab)->CTK_SEQUEN)		)
	TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"Novo Valro de contabilização"+ Str(nTotal))
	TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"Fim teste Valor")
	TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"JOB CTBCTK TOTVS__________________________________________________")
	
	
	
	
 	RodaProva( nHdlPrv,nTotal )     	
	cA100Incl(cArquivo,nHdlPrv,3 /*nOpcx*/,cLote,.F.,.F.,/*cOnLine*/,/*dData*/,/*dReproc*/,/*@aFlagCTB*/,/*aDadosProva*/,aDiario ) 	
	DbSelectArea("CTK")		
	DbGoto(nRecCTK)		
	TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"Foi necessario recontabilizar" )
	DbSelectArea("CTK")		
	DbGoto(nRecCTK)			
	DeletaCtk(((cTab)->CTK_SEQUEN))	
	DbSelectArea((cTab))
	DbGoto(nRecCTab)		
	(cTab)->(DbSkip())                              
	TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"Terminado recontabilizaçao" )	
Enddo                  
dDatabase:=dDataSav    
	// Restaurar a ct5
	n:= 1         
	While n<= len(aBkp)
		DbSelectArea("CT5")
		dbSetOrder(1)
		DbGoto(aBkp[n][1])	
 		RecLock("CT5",.F.)
		Replace (&(aBkp[N][2]))  With aBkp[N][3]
		MsUnLock()                        
		n++
	Enddo	

(cTab)->(dbCloseArea())	
TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"Processo de re-contabilização encerrado")
Return()








/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBSLDJOB ºAutor  ³Microsiga           º Data ³  xx/xx/xx   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function TConout(cMsg,lLog)
DEFAULT lLog	:=	.T.

cMsg	:="["+Dtoc(MSDate())+" "+Time()+"] "+cMsg

Conout( cMsg )

If lDebug .And. lLog
	Conout( cMsg)
Endif

PtInternal(1,cMsg)

Return cMsg


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBSLDJOB ºAutor  ³Microsiga           º Data ³  xx/xx/xx   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function DeletaCtk(cSequen)
Local cQuery := ""

cQuery := "SELECT R_E_C_N_O_" + CRLF
cQuery += "FROM " + RetSQLName("CTK") + CRLF
cQuery += "WHERE CTK_SEQUEN ='"+ cSequen +"'" 

cQuery := ChangeQuery(cQuery)
TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"A query de verificação da necessidade de contablilzar e : " )	
TConout("Filial" + cEmpAnt+cFilAnt+ "|"+cQuery)				                                            
TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"JOB CTBCTK TOTVS__________________________________________________" )	
cTabDel := GetNextAlias()
TcQuery cQuery NEW ALIAS ((cTabDel))
DbSelectArea((cTabDel))
(cTabDel)->(DbGoTop())        
TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"comecou a deletar a sequencia " + cSequen )		
While ((cTabDel)->(!Eof()))   
	nReccTabDel:= (cTabDel)->(Recno())
	nRecCTK:= ((cTabDel)->R_E_C_N_O_)  
	DbSelectArea("CTK")		
	DbGoto(nRecCTK)		
	TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"Registro" + STR(nRecCTK) + "Da tabela CTK foi deletado")	
	CTK->(MsUnlock())
	Reclock("CTK",.F.)
	CTK->(dbDelete())
	MsUnlock()		
	DbSelectArea((cTabDel))
	DbGoto(nReccTabDel)		
	(cTabDel)->(DbSkip())                              
Enddo                                                       
TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"fim da deleção da sqequencia" + cSequen )		
(cTabDel)->(dbCloseArea())	

Return 




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBSLDJOB ºAutor  ³Microsiga           º Data ³  xx/xx/xx   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function IncluiReg(cFil,cData,Recn)
Local cQuery :=''
Default Recn :=1

cQuery := "INSERT INTO XAB"+cEmpAnt+"(XAB_FILIAL, XAB_DATA, D_E_L_E_T_,R_E_C_N_O_) Values(" 
cQuery += "'"+cFil+"',"
cQuery += "'"+cData+"',"
cQuery += "' ',"
cQuery += str(Recn)+")" 
TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"A query de inclusão e : " )	
TConout(cQuery)				                                            
TConout("Filial" + cEmpAnt+cFilAnt+ "|"+"JOB CTBCTK TOTVS__________________________________________________" )	

TCSQLExec(cQuery)         


Return 

Static FUNCTION CRIAXAB()
	Local cTabXAB 	:= "XAB"+cEmpAnt
	Local aCampos 	:= {}
	Local cArq1		:= ""
	Conout("Filial" + cEmpAnt+cFilAnt+ "|"+"Inicido processo de criacao da tabela XAB")

	aadd(aCampos,{"XAB_FILIAL","C",Len(cFilAnt),0})
	aadd(aCampos,{"XAB_DATA","C",8,0})

	cArq1 := CriaTrab(Nil,.F.)                //Arquivo TMP + IDX 1

	MsCreate( cTabXAB , aCampos, "TOPCONN" )
	Sleep(500)

	dbUseArea( .T. , "TOPCONN" , cArq1 , cTabXAB , .T. , .F. )
	Conout("Filial" + cEmpAnt+cFilAnt+ "|"+"Terminado processo de criacao da tabela XAB")

RETURN 


STATIC FUNCTION abcPosic(cRotina,cTABOri,cLp)

//Local aArea := getArea()

If 'SE1' $ cTABOri
	dbSelectArea('SA1')
	dbSetOrder(1)
	dbSeek(xFilial('SA1')+SE1->(E1_CLIENTE+E1_LOJA) )

	dbSelectArea('SED')
	dbSetOrder(1)
	dbSeek(xFilial('SED')+SE1->E1_NATUREZ )

	

Elseif 'SE2' $ cTABOri

	dbSelectArea('SA2')
	dbSetOrder(1)
	dbSeek(xFilial('SA2')+SE2->(E2_FORNECE+E2_LOJA) )

	dbSelectArea('SED')
	dbSetOrder(1)
	dbSeek(xFilial('SED')+SE2->E2_NATUREZ )
	
Elseif 'SE5' $ cTABOri

	dbSelectArea('SA1')
	dbSetOrder(1)
	dbSeek(xFilial('SA1')+SE5->(E5_CLIFOR+E5_LOJA) )
	
	dbSelectArea('SA2')
	dbSetOrder(1)
	dbSeek(xFilial('SA2')+SE5->(E5_CLIFOR+E5_LOJA) )

	dbSelectArea('SED')
	dbSetOrder(1)
	dbSeek(xFilial('SED')+SE5->E5_NATUREZ )

	dbSelectArea('SA6')
	dbSetOrder(1)
	dbSeek(xFilial('SA6')+SE5->(E5_BANCO+E5_AGENCIA+E5_CONTA) )
	
	dbSelectArea('SE1')
	dbSetOrder(1)
	dbSeek( SE5->(E5_FILORIG+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO) )
	
	dbSelectArea('SE2')
	dbSetOrder(1)
	dbSeek( SE5->(E5_FILORIG+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA) )
	
Elseif 'SEF' $ cTABOri

	dbSelectArea('SA6')
	dbSetOrder(1)
	dbSeek(xFilial('SA6')+SEF->(EF_BANCO+EF_AGENCIA+EF_CONTA) )

	dbSelectArea('SE1')
	dbSetOrder(1)
	dbSeek( xFilial('SE1')+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO) )
	
	dbSelectArea('SE2')
	dbSetOrder(1)
	dbSeek( xFilial('SE2')+SEF->(EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_FORNECE+EF_LOJA) )
	
	dbSelectArea('SED')
	dbSetOrder(1)
	dbSeek(xFilial('SED')+SEF->EF_NATUR )
	
Elseif 'SD1' $ cTABOri

	dbSelectArea('SA2')
	dbSetOrder(1)
	dbSeek(xFilial('SA2')+SD1->(D1_FORNECE+D1_LOJA) )
	
	dbSelectArea('SB1')
	dbSetOrder(1)
	dbSeek(xFilial('SB1')+SD1->D1_COD )

	dbSelectArea('SF4')
	dbSetOrder(1)
	dbSeek(xFilial('SF4')+SD1->D1_TES )

	dbSelectArea('SF1')
	dbSetOrder(1)
	dbSeek(xFilial('SF1')+SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_TIPO) )

	/*
	dbSelectArea('SDE')
	dbSetOrder(1)
	dbSeek(xFilial('SDE')+SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_ITEM)
	
	ESSE REGISTRO SDE, CASO SEJA LP 651 OU 656, É TRETA! POIS A ORIGEM GRAVADA NO CTK E CV3 É O ALIAS SD1.
	ENTENDO QUE O CORRETO SERIA GRAVAR SDE POIS A CONTABILIZACAO É BASEADA EM UM DETERMINADO ITEM DE RATEIO
	DE UM DETERMIANDO ITEM DA NOTA.
	CASO SEJA NECESSARIO REVER ESTE CASO, DEVERIAMOS CHAMAR A DETPROVA 'N' VEZES, OU SEJA, PARA CADA ITEM
	RATEADO (SDE) REFERENTE ÀQUELE ITEM DA NOTA (SD1)
	*/
		
Elseif 'SD2' $ cTABOri

	dbSelectArea('SA1')
	dbSetOrder(1)
	dbSeek(xFilial('SA1')+SD2->(D2_CLIENTE+D2_LOJA) )
	
	dbSelectArea('SB1')
	dbSetOrder(1)
	dbSeek(xFilial('SB1')+SD2->D2_COD )
	
	dbSelectArea('SC5')
	dbSetOrder(1)
	dbSeek(xFilial('SC5')+ SD2->D2_PEDIDO )

	dbSelectArea('SC6')
	dbSetOrder(1)
	dbSeek(xFilial('SC6')+ SD2->(D2_PEDIDO+D2_ITEMPV) )

	dbSelectArea('SF4')
	dbSetOrder(1)
	dbSeek(xFilial('SF4')+SD2->D2_TES )
	
	dbSelectArea('SF2')
	dbSetOrder(1)
	dbSeek(xFilial('SF2')+SD2->(D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_FORMUL+D2_TIPO) )

//Elseif 'SD3' $ cTABOri

Elseif 'SN3' $ cTABOri

	
	dbSelectArea('SN1')
	dbSetOrder(1)
	dbSeek(xFilial('SN1')+SN3->(N3_CBASE+N3+ITEM) )

	dbSelectArea('SNG')
	dbSetOrder(1)
	dbSeek(xFilial('SNG')+SN1->N1+GRUPO )

Elseif 'SN4' $ cTABOri

	dbSelectArea('SN1')
	dbSetOrder(1)
	dbSeek(xFilial('SN1')+SN4->(N4_CBASE+N4+ITEM) )

	dbSelectArea('SNG')
	dbSetOrder(1)
	dbSeek(xFilial('SNG')+SN1->N1+GRUPO )

	dbSelectArea('SN3')
	dbSetOrder(1)
	dbSeek(xFilial('SN3')+SN4->(N4_CBASE+N4+ITEM+N4_TIPO) )
		
Elseif 'SF1' $ cTABOri

	dbSelectArea('SA2')
	dbSetOrder(1)
	dbSeek(xFilial('SA2')+SF1->(F1_FORNECE+F1_LOJA) )


Elseif 'SF2' $ cTABOri

	dbSelectArea('SA1')
	dbSetOrder(1)
	dbSeek(xFilial('SA1')+SF2->(F2_CLIENTE+F2_LOJA) )
		
Endif

Return
