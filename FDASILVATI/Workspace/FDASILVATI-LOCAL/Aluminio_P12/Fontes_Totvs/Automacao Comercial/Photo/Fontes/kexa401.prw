#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXA400.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA401   บAutor  ณMarcos Farineli     บ Data ณ  04/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChamada da rotina KEXA400                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXA401()

Local  aArea
Local  aFixe

Private aRotina
Private cCadastro
Private cString
Private lNovo

cString  := "PA1"
cCadastro:= STR001 
aArea    := GetArea()
DbSelectArea("PA1")

If Len(TamSX3("PA1_DESCRI")) # 0
	aFixe   :=    { { STR046,"PA1_ENVELO  " },;	  		//"Num. do Envelope"
				     { STR047,"PA1_FLGSTA  " },;	  		//"Situacao"
				     { STR072,"PA1_DESCRI  " },;  		//"Descricao"
			        { STR048,"PA1_NOMCLI  " },;	  		//"Nome do Cliente"
                 { STR087,"PA1_TELCLI  " },;	  		//"Tel. do Cliente"
                 { STR050,"PA1_DTAPRE  " },;     		//"Dta Prevista"
                 { STR051,"PA1_DTAINC  " } } 			//"Dta Inclusao"
Else
	aFixe   :=    { { STR046,"PA1_ENVELO  " },;	  		//"Num. do Envelope"
				     { STR047,"PA1_FLGSTA  " },;	  		//"Situacao"
			        { STR048,"PA1_NOMCLI  " },;	  		//"Nome do Cliente"
                 { STR087,"PA1_TELCLI  " },;	  		//"Tel. do Cliente"
                 { STR050,"PA1_DTAPRE  " },;     		//"Dta Prevista"
                 { STR051,"PA1_DTAINC  " } } 			//"Dta Inclusao"
EndIf

aRotina := { { STR002,"AxPesqui"      , 0, 1},;   //Pesquisar
             { STR029,'KEXA400("R")', 0, 2},;    //Re&utilizacao
             { STR019,'KEXA400("P")', 0, 3},;    //P&recificacao         
             { STR030,'KEXA400("B")', 0, 4}}     //Baixar/Cortesia        

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString,aFixe,,,)

RestArea(aArea)
RetIndex("PA1")

Return