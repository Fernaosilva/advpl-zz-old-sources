/*
Programa..: UPDSGA21.PRW
Objetivo..: UPDATE DE ATUALIZACAO PARA INCLUSAO DA TABELA TDR E SEUS RELACIONAMENTOS
Autor.....: LUCIANO CAMPOS DE SANTANA
Data/Hora.: 27/03/2013 - 08:30
Obs.......: 
*/
#INCLUDE "PROTHEUS.CH"    
#INCLUDE "UPDSGACH.CH"
#DEFINE UPDVERSAO 1
*--------------------------------------------------------------------
USER FUNCTION UPDSGA21()
LOCAL cMODULO,bPREPAR,nVERSAO,bFINISH
*
cMODULO := "SGA"
bPREPAR := {|| FGAB21INI()}
nVERSAO := UPDVERSAO
bFINISH := {|| }
bVerEmp := {|| FGAB21EMP()}
NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
RETURN(NIL)
*--------------------------------------------------------------------
STATIC FUNCTION FGAB21INI()                    
LOCAL cUSDFIL,cRSVFIL,cUSDCHV,cRSVCHV,cUSDNOR,cRSVNOR,cUSDOBR,cRSVOBR,nTAMFIL
*
aSX2      := {}    
aSIX      := {}
aSX3      := {}   
aSX7      := {}                                                           
aHELP     := {}                                                          
aSX9      := {}
aSX3ALTER := {}

DBSELECTAREA("SX3")
// FILIAL PADRAO SGA
SX3->(DBSETORDER(2))
SX3->(DBSEEK("QAD_FILIAL"))
cUSDFIL := SX3->X3_USADO
cRSVFIL	:= SX3->X3_RESERV
nTAMFIL := SX3->X3_TAMANHO

// CHAVE PADRAO SGA
SX3->(DBSETORDER(2))
SX3->(DBSEEK("QAD_CUSTO"))
cUSDCHV := SX3->X3_USADO
cRSVCHV	:= SX3->X3_RESERV

// OBRIGATORIO PADRAO SGA
SX3->(DBSETORDER(2))
SX3->(DBSEEK("QAD_DESC"))
cUSDOBR	:= SX3->X3_USADO
cRSVOBR	:= SX3->X3_RESERV

// NORMAL PADRAO SGA
SX3->(DBSETORDER(2))
SX3->(DBSEEK("QAD_STATUS"))
cUSDNOR := SX3->X3_USADO
cRSVNOR	:= SX3->X3_RESERV

// SX2 - Novas tabelas
aAdd(aSX2,{"TDR",Nil,STR0508,STR0508,STR0508,"E","TDR_FILIAL+TDR_REVISA"}) //## "Cadastro de Revisoes"
// SX2 - tabelas atualizadas
AADD(aSX2,{"TAB",Nil,Nil,Nil,Nil,Nil,Nil})

// SIX
AADD(aSIX,{"TDR","1","TDR_FILIAL+TDR_REVISA",STR0509,STR0509,STR0509,"S","   ","S"}) //##"Revisao"
AADD(aSIX,{"TDR","2","TDR_FILIAL+TDR_DESCRI",STR0187,STR0187,STR0187,"S","   ","S"}) //##"Descricao"

// SX3 - INCLUSAO DE CAMPOS NOVOS
AADD(aSX3,{"TDR","01",; // ALIAS, ORDEM
           "TDR_FILIAL","C",nTAMFIL,0,; // Campo, Tipo, Tamanho, Decimais
           STR0058,STR0058,STR0058,; // Tit. Port.,Tit.Esp.,Tit.Ing. //## "Filial"
           STR0059,STR0059,STR0059,; //Desc. Port.,Desc.Esp.,Desc.Ing. //##"Filial do Sistema"
           "@!",; //Picture
           "",; //Valid
           cUSDFIL,; //Usado
           " " ,; //Relacao
           "",1,cRSVFIL," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","N"," "," "," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " "," "," ","033"," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
AADD(aSX3,{"TDR","02",; // ALIAS, ORDEM
           "TDR_REVISA","C",6,0,; // Campo, Tipo, Tamanho, Decimais
           STR0509,STR0509,STR0509,; //Tit. Port.,Tit.Esp.,Tit.Ing. // ##"Revisao"
           STR0510,STR0510,STR0510,; //Desc. Port.,Desc.Esp.,Desc.Ing. //##"Codigo da Revisao"
           "@!",; //Picture
           'ExistChav("TDR")',; //Valid
           cUSDCHV,; //Usado
           " " ,; //Relacao
           "",1,cRSVCHV," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","A","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " "," "," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder
AADD(aSX3,{"TDR","03",; // ALIAS, ORDEM
           "TDR_DESCRI","C",50,0,; // Campo, Tipo, Tamanho, Decimais
           STR0187,STR0187,STR0187,; //Tit. Port.,Tit.Esp.,Tit.Ing. //##"Descricao"
           STR0511,STR0511,STR0511,; //Desc. Port.,Desc.Esp.,Desc.Ing. //## "Descricao da Revisao"
           "@!",; //Picture
           "NAOVAZIO()",; //Valid
           cUSDOBR,; //Usado
           " ",; //Relacao
           "",1,cRSVOBR," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","S","A","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " "," "," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder        
AADD(aSX3,{"TAB","28",; // ALIAS, ORDEM
           "TAB_REVISA","C",06,0,; // Campo, Tipo, Tamanho, Decimais
           STR0512,STR0512,STR0512,; //Tit. Port.,Tit.Esp.,Tit.Ing. //##"Cod.Revisao" 
           STR0510,STR0510,STR0510,; //Desc. Port.,Desc.Esp.,Desc.Ing. //##"Codigo da Revisao"
           "@!",; //Picture
           "VAZIO() .OR. EXISTCPO('TDR',M->TAB_REVISA)",; //Valid
           cUSDOBR,; //Usado
           " ",; //Relacao
           "TDR",1,cRSVOBR," "," ",; //F3,Nivel,Reserv,Check,Trigger
           "S","N","A","R"," ",; //Propri,Browse,Visual,Context,Obrigat
           " ",; //VldUser
           " "," "," ",; //Box Port.,Box Esp.,Box Ing.
           " "," "," "," "," " }) //PictVar,When,Ini BRW,GRP SXG,Folder        
// Help
AADD(aHELP,{"TDR_FILIAL",STR0059}) //##"Filial do Sistema"
AADD(aHELP,{"TDR_REVISA",STR0510}) //##"Código da Revisão"
AADD(aHELP,{"TDR_DESCRI",STR0511}) //##"Descrição da Revisão" 
*
AADD(aHELP,{"TAB_REVISA",STR0510}) //##"Codigo da Revisao"
Return
*--------------------------------------------------------------------
Static Function FGAB21EMP()
	Local lRet
	
	lRet := NGCADICBASE("TA7_PLANAC",'A',"TA7",.F.)
	If IsInCallStack("NGCRIAUPD")
		If !lRet
			NGUpdObserv(STR0446+" UPDSGA34",.F.)//"É necessário executar primeiramente o update"
		EndIf
	EndIf   
		
Return lRet