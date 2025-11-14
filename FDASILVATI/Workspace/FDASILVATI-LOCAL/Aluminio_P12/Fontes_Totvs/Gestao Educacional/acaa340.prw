#INCLUDE "Acaa340.ch" 
Static Function MenuDef()
Return StaticCall(MATXATU,MENUDEF)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA340   ºAutor  ³Edney Souza         º Data ³  08/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cadastro de Reconhecimentos do MEC                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Diplomas                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACAA340()

Private aMemos := {{"JCF_MEMO3","JCF_DECRET"}}    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//Funcao de Ajuste SX3
AjustaSX3()

AxCadastro("JCF",STR0001) //"Cadastro de Reconhecimentos do MEC"

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |AC340Unid ºAutor  ³Flavia Monzano      º Data ³ 21/06/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que faz a validacao, a partir                       ¹±±
±±º          | do campo JCF_UNIDAD caso exista.             			  ¹±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA340                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC340Unid()
Local lRet
lRet := ExistCpo("JA3",M->JCF_UNIDAD) .And. ExistChav("JCF",M->JCF_CURSO+M->JCF_UNIDAD+DTOS(M->JCF_DATA1)) .And. FreeForUse("JCF",M->JCF_CURSO+M->JCF_UNIDAD+DTOS(M->JCF_DATA1))
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |AC340DT1  ºAutor  ³Flavia Monzano      º Data ³ 21/06/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que faz a validacao, a partir                       ¹±±
±±º          | do campo JCF_DATA1, tratando a existencia do 			  ¹±±
±±º          | campo JCF_UNIDAD                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA340                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC340DT1()
Local lRet
If JCF->( FieldPos("JCF_UNIDAD") ) > 0
	lRet := ExistChav("JCF",M->JCF_CURSO+M->JCF_UNIDAD+DTOS(M->JCF_DATA1)) .And. FreeForUse("JCF",M->JCF_CURSO+M->JCF_UNIDAD+DTOS(M->JCF_DATA1))
Else
	lRet := ExistChav("JCF",M->JCF_CURSO+DTOS(M->JCF_DATA1))
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |AC340Cur  ºAutor  ³Flavia Monzano      º Data ³ 21/06/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que faz a validacao, a partir                       ¹±±
±±º          | do campo JCF_CURSO, tratando a existencia do 			  ¹±±
±±º          | campo JCF_UNIDAD                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA340                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC340Cur()
Local lRet
If JCF->( FieldPos("JCF_UNIDAD") ) > 0
	lRet := ExistCpo("JAF",M->JCF_CURSO) .And. ACNivSec( M->JCF_CURSO ) .and. ExistChav("JCF",M->JCF_CURSO+M->JCF_UNIDAD+DTOS(M->JCF_DATA1)) .And. FreeForUse("JCF",M->JCF_CURSO+M->JCF_UNIDAD+DTOS(M->JCF_DATA1))
Else
	lRet := ExistCpo("JAF",M->JCF_CURSO) .And. ACNivSec( M->JCF_CURSO ) .and. ExistChav("JCF",M->JCF_CURSO+DTOS(M->JCF_DATA1)) .And. FreeForUse("JCF",M->JCF_CURSO+DTOS(M->JCF_DATA1))
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX3 ºAutor  ³Flavia Monzano      º Data ³ 21/06/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que faz a correcao do dicionario de dados, tratan   º±±
±±º			 | do a existencia do campo JCF_UNIDAD.                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA340                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX3()
Local aAreaSX3 := SX3->( GetArea() )
Local cUsado    := ""
Local cReserv	:= ""
Local cBrowse	:= ""
Local cVisual   := ""
Local cUsado2 	:= ""
Local cReserv2	:= ""
Local cBrowse2	:= ""
Local cVisual2	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza X3_USADO do campo JCF_MEMO3 se necessario 						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
SX3->( dbSetOrder(2) )           

SX3->( dbSeek( "JAF_MEMO1" ) )
cUsado  := SX3->X3_USADO
cReserv := SX3->X3_RESERV
cBrowse := SX3->X3_BROWSE
cVisual := SX3->X3_VISUAL

SX3->( dbSeek( "JAF_DISLEG" ) )
cUsado2  := SX3->X3_USADO
cReserv2 := SX3->X3_RESERV
cBrowse2 := SX3->X3_BROWSE
cVisual2 := SX3->X3_VISUAL

if SX3->( dbSeek( "JCF_MEMO3" ) ) .and. ( SX3->X3_USADO # cUsado .or. SX3->X3_RESERV # cReserv .or. SX3->X3_BROWSE # cBrowse .or. SX3->X3_VISUAL # cVisual )
	RecLock("SX3",.F.)
	SX3->X3_USADO  := cUsado
	SX3->X3_RESERV := cReserv
	SX3->X3_BROWSE := cBrowse 
	SX3->X3_VISUAL := cVisual
	SX3->(MsUnlock())
endif   

if SX3->( dbSeek( "JCF_DECRET" ) ) .and. ( SX3->X3_USADO # cUsado2 .or. SX3->X3_RESERV # cReserv2 .or. SX3->X3_BROWSE # cBrowse2 .or. SX3->X3_VISUAL # cVisual2 )
	RecLock("SX3",.F.)
	SX3->X3_USADO  := cUsado2
	SX3->X3_RESERV := cReserv2
	SX3->X3_BROWSE := cBrowse2 
	SX3->X3_VISUAL := cVisual2
	SX3->(MsUnlock())
endif	

SX3->( dbSeek( "JCF_DATA1" ) )
                                                                                 
if JCF->( FieldPos("JCF_UNIDAD") ) > 0
	if !AllTrim(SX3->X3_VALID) == 'ExistChav("JCF",M->JCF_CURSO+M->JCF_UNIDAD+DTOS(M->JCF_DATA1))'
		RecLock( "SX3", .F. )
		Replace SX3->X3_VALID With 'ExistChav("JCF",M->JCF_CURSO+M->JCF_UNIDAD+DTOS(M->JCF_DATA1))'		
 		SX3->( MsUnlock() )
 	endif    
 	
 	SX3->( dbSeek( "JCF_CURSO" ) )
 	if !AllTrim(X3_VALID) == 'ExistChav("JCF",M->JCF_CURSO+M->JCF_UNIDAD+DTOS(M->JCF_DATA1))'
		RecLock( "SX3", .F. )
		Replace SX3->X3_VALID With 'ExistChav("JCF",M->JCF_CURSO+M->JCF_UNIDAD+DTOS(M->JCF_DATA1))'
 		SX3->( MsUnlock() )                	
 	endif      
 	
else     
	if !AllTrim(SX3->X3_VALID) == 'ExistChav("JCF",M->JCF_CURSO+DTOS(M->JCF_DATA1))'
		RecLock( "SX3", .F. )
		Replace SX3->X3_VALID With 'ExistChav("JCF",M->JCF_CURSO+DTOS(M->JCF_DATA1))'
	 	SX3->( MsUnlock() )
	endif     
	
	SX3->( dbSeek( "JCF_CURSO" ) )
	if !AllTrim(X3_VALID) == 'ExistChav("JCF",M->JCF_CURSO+DTOS(M->JCF_DATA1))'
		RecLock( "SX3", .F. )
		Replace SX3->X3_VALID With 'ExistChav("JCF",M->JCF_CURSO+DTOS(M->JCF_DATA1))'
	 	SX3->( MsUnlock() )
	endif     
	
endif

SXB->( dbSetOrder(1) )
if SXB->( dbSeek("J20   503") )
	// Elimina os filtros tipo 5 SEQUENCIA 3
	RecLock("SXB",.F.)
	SXB->( dbDelete() )
	SXB->( msUnlock() )
endif

RestArea( aAreaSX3 )

Return Nil
