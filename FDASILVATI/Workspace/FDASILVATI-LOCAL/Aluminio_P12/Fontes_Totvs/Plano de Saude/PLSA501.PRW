
#define K_PesqNota 8
#define K_Analise  7
#include "PLSMGER.CH"
#include "PROTHEUS.CH"
#include "TCBROWSE.CH"

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSA501 Ё Autor Ё Alexander            Ё Data Ё 30.06.2005 Ё╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Analise de Glosas x Criticas BX5							  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA501()
                        
LOCAL cConteudo  := ''
LOCAL lSair 	 := .T.
LOCAL aMatFil    := PLSA498FAD(.F.)
LOCAL cOperad    := PLSRtCdUsr()
LOCAL cIntPad    := PlsIntPad()   
LOCAL cFiltro    := ''
LOCAL aFields	 := {}
LOCAL aHeader 	 := {}
LOCAL aHeaderAux := {}
LOCAL aCols		 := {}
LOCAL cAlias    
LOCAL nReg
LOCAL aRet
LOCAL cSql
LOCAL cConteudoAux
LOCAL cBoxC     
LOCAL ni

PRIVATE cCadastro := "Analise de Glosa x Criticas"
PRIVATE INCLUI 	  := .F.                           
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Checa se a tabela existe												 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !PLSALIASEX("BX5") 
   MsgInfo("Para funcionamento desta rotina e necessario a tabela BX5!") 
   Return
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Checa se o campo existe												Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BDX->( FieldPos("BDX_CRIANA") ) == 0 
   MsgInfo("Para esta rotina funcionar corretamente, os campo BDX_CRIANA e BDX_IMGCRI devem ser criados!")
   Return
EndIf                          
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Checa se foi cancelado na tela de filtro							Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! aMatFil[1]
   Return
Endif      
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta o filtro conforme digitado									Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(AllTrim(aMatFil[2])) .And. AllTrim(aMatFil[2]) <> "()" 
   cFiltro := " AND BCI_TIPGUI IN ("+AllTrim(aMatFil[2]) + ") "
EndIf   
cFiltro += Alltrim(STRTRAN(aMatFil[3],".and.", " AND "))

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Por classe de auditor (Daher)                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BX4->(DbSetOrder(1))       
If BX4->(MsSeek(xFilial("BX4")+cOperad+cIntPad))
	If  BX4->(FieldPos("BX4_CLARDA")) > 0 .and.;
	    BX4->(FieldPos("BX4_AUDITO")) > 0 .and.;
	    BCI->(FieldPos("BCI_TIPPRE")) > 0
	    
	     cRDA := alltrim(BX4->BX4_CLARDA)
	     If BX4->BX4_AUDITO == "1" .and. !Empty(cRDA)     
	     
     		cRDA := strtran(cRDA,",","','")
     		cRDA := "('" + cRDA + "')"
     		cFiltro += " AND BCI_TIPPRE IN " + cRDA 		
     		
	     EndIf
	     
	EndIf          
	
EndIf                                              
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Select com os dados do operador										Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSql := " SELECT DISTINCT BDX_CRIANA,BCL_TIPGUI,BCL_DESCRI,BCI_CODRDA,BCI_NOMRDA,BDX_CODOPE,BDX_CODLDP,BDX_CODPEG,BDX_NUMERO,BDX_CODPRO,BDX_CODGLO,BDX_DESPRO "
cSql += " FROM "+RetSQLName("BX5")+","+RetSQLName("BDX")+","+RetSQLName("BCI")+","+RetSQLName("BCL")
cSql += " WHERE "+RetSQLName("BX5")+".D_E_L_E_T_ = '' "
cSql += "   AND BX5_FILIAL = '"+xFilial("BX5")+"' "
cSql += "   AND BX5_CODOPE = '"+cOperad+"' "
cSql += "   AND BX5_CODINT = '"+cIntPad+"' "

cSql += "   AND "+RetSQLName("BDX")+".D_E_L_E_T_ = '' "
cSql += "   AND BDX_FILIAL = '"+xFilial("BDX")+"' "
cSql += "   AND BDX_CODOPE = BX5_CODINT "
cSql += "   AND BDX_CODGLO = (BX5_PROPRI+BX5_CODGLO) "
cSql += "   AND BDX_TIPREG = '1' "                      
cSql += "   AND BDX_ACAO   = '' "                      

cSql += "   AND "+RetSQLName("BCI")+".D_E_L_E_T_ = '' "
cSql += "   AND BCI_FILIAL = '"+xFilial("BCI")+"' "
cSql += "   AND BCI_CODOPE = BDX_CODOPE "
cSql += "   AND BCI_CODPEG = BDX_CODPEG " 
cSql += "   AND BCI_CODLDP = BDX_CODLDP "
cSql += "   AND BCI_SITUAC = '1'  "
cSql += cFiltro
cSql += "   AND "+RetSQLName("BCL")+".D_E_L_E_T_ = '' "
cSql += "   AND BCL_FILIAL = '"+xFilial("BCL")+"' "
cSql += "   AND BCL_CODOPE = BCI_CODOPE "
cSql += "   AND BCL_TIPGUI = BCI_TIPGUI "

cSql += " ORDER BY BCL_TIPGUI,BCI_CODRDA,BDX_CODPEG,BDX_NUMERO "
PLSQuery(cSQL,"TRB")  
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Sai se nao existir registro											Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If TRB->( Eof() )
   Aviso('AtenГЦo','NЦo existe glosa a ser analisada por este operador',{"Ok"})
   TRB->( DbCloseArea() )
   Return
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a estrutura da area de trabalho								Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aFields := TRB->( DbStruct() )                                        
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a aHeader para a CriGen										Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SX3->( DbSetOrder(2) )
For nI := 1 To Len(aFields)
	SX3->( MsSeek( &( "'"+aFields[nI,1]+"'" ) ) )
	cTitulo  := Trim(X3TITULO())                     
	nTamanho := SX3->X3_TAMANHO
	If Len(cTitulo) > nTamanho
	   nTamanho := Len(cTitulo)*4.4
	Else
	   nTamanho := nTamanho*3.6
	EndIf                               
	AaDd( aHeader   ,{cTitulo,SX3->X3_PICTURE,nTamanho} )
	AaDd( aHeaderAux,{Nil,aFields[nI,1],Nil,Nil} ) // Somente para poder achar o campo
Next                                                                   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a aCols														Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCols := Array(0,Len(aFields)+1)
While !TRB->( Eof() )    
	cConteudo := ''
    For nI := 1 To Len(aFields)    
     	cConteudoAux := &( 'TRB->'+aFields[nI,1] )
     	cBoxC 	  	 := Posicione('SX3' , 2 , aFields[nI,1] , 'X3_CBOX')                         
   	    If !Empty(cBoxC)
            cConteudoAux := alltrim(X3COMBO(aFields[nI,1],cConteudoAux))
	   	EndIf                                                     
 	    cConteudo += "'"+cConteudoAux+"',"
    Next           
    cConteudo += '.F.'
    &(' Eval( {||  AaDd( aCols,{'+cConteudo+'} ) } ) ')    
	TRB->( DbSkip() )   
EndDo
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha area de trabalho												Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRB->( DbCloseArea() )                                          
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega a Crigen e chama a tela de analise de glosa					Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While lSair         
	aRet  := PLSCRIGEN(aCols,aHeader,"Analise de Glosas",nil,nil)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se clicou no botao ok												Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lSair := aRet[1]
	If lSair            
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Pega a tabela referenta ao tipo de guia							   Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   BCL->( DbSetOrder(1) ) //BCL_FILIAL + BCL_CODOPE + BCL_TIPGUI
	   BCL->( MsSeek( xFilial('BCL')+aCols[aRet[2],PLRETPOS("BDX_CODOPE",aHeaderAux)]+aCols[aRet[2],PLRETPOS("BCL_TIPGUI",aHeaderAux)] ) )
	   cAlias := BCL->BCL_ALIAS

	   &( cAlias+'->( DbSetOrder(1) )' ) 
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Monta a chave													   Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   cChave := aCols[aRet[2],PLRETPOS("BDX_CODOPE",aHeaderAux)]+;
	   			 aCols[aRet[2],PLRETPOS("BDX_CODLDP",aHeaderAux)]+;
	   			 aCols[aRet[2],PLRETPOS("BDX_CODPEG",aHeaderAux)]+;
	   			 aCols[aRet[2],PLRETPOS("BDX_NUMERO",aHeaderAux)]
	   
	   &( cAlias+'->( MsSeek( xFilial("'+cAlias+'")+"'+cChave+'12") )' )
	   
	   nReg   := &( cAlias+'->( Recno() )' )							  	  
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё chama a tela de analise de glosa									   Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       PLSA500ACT(cAlias,nReg,K_Analise)							     
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Verifica qual achao foi tomada tando na glosa quanto na critica	   Ё
	   //Ё e atualiza o acols da crigen										   Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   BDX->( DbSetOrder(1) ) //BDX_FILIAL + BDX_CODOPE + BDX_CODLDP + BDX_CODPEG + BDX_NUMERO + BDX_ORIMOV + BDX_CODPAD + BDX_CODPRO + BDX_SEQUEN + BDX_CODGLO
	   BDX->( MsSeek( xFilial('BDX')+cChave ) )            
	   While !BDX-> ( Eof() ) .and. BDX->(BDX_FILIAL + BDX_CODOPE + BDX_CODLDP + BDX_CODPEG + BDX_NUMERO) == xFilial('BDX')+cChave
	       If BDX->BDX_TIPREG = '1' 
	          nPos := Ascan(aCols,{ | x | ( x[PLRETPOS("BDX_CODOPE",aHeaderAux)]+;
	          								 x[PLRETPOS("BDX_CODLDP",aHeaderAux)]+;
	          								 x[PLRETPOS("BDX_CODPEG",aHeaderAux)]+;
	          								 x[PLRETPOS("BDX_NUMERO",aHeaderAux)]+;
	          								 x[PLRETPOS("BDX_CODPRO",aHeaderAux)]+;
	          								 x[PLRETPOS("BDX_CODGLO",aHeaderAux)]) == BDX->(BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_CODPRO+BDX_CODGLO) } )
        	  If !Empty(BDX->BDX_ACAO)		      
				  If nPos <> 0
					 adel( aCols , nPos )
				 	 asize( aCols,Len( aCols )-1 )	
				  EndIf	
			  Else
	  	          If !Empty(BDX->BDX_CRIANA)
			          aCols[aRet[2],PLRETPOS("BDX_CRIANA",aHeaderAux)] := Iif( BDX->BDX_CRIANA == '1','Autorizado','Nao Autorizado' )
			      EndIf    
			  EndIf	  
	       EndIf
	       If Empty(aCols)
	          lSair := .F.
	          Exit
	       EndIf
	       BDX->( DbSkip() )
	   EndDo
	   	   
	EndIf	
EndDo	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return                                         
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁVldCritica╨Autor  ЁAlexander           ╨ Data Ё  13/07/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁCheca se pode Analisar a Critica							  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/         
Function VldCritica(cCodGlo,cFun)
LOCAL lRet 		:= .T. 
DEFAULT cCodGlo := Iif( Type("M->BDX_CODGLO") <> 'U',M->BDX_CODGLO,'')
DEFAULT cFun	:= 'PLSA501'
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se o operador tem direito de analisar a critica			Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cFun == 'PLSA501'
	BX5->( DbSetOrder(1) ) //BX5_FILIAL + BX5_CODOPE + BX5_CODINT + BX5_PROPRI + BX5_CODGLO
	lRet :=  BX5->( MsSeek( xFilial("BX5")+PLSRtCdUsr()+PlsIntPad()+cCodGlo ) ) .And. BDX->BDX_TIPREG == "1"    
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Verifica se o operador tem direito de analisar a critica			
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Return(lRet)

