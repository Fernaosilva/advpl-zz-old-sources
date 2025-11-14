#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "LOJNFCE.CH"
#INCLUDE "AUTODEF.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "FWPRINTSETUP.CH"
#INCLUDE "RPTDEF.CH"

Static aIDEnt	 := {}	//IDENT da tabela SPED000 para NFC-e e NF-e
Static aMVTSS	 := Nil
Static oLjNFCe	 := Nil
Static aICMSST	 := {}
Static aNFCeW02  := {}
Static aNFCeW17  := {}
Static aTotNaoFis:= {0,0,0}		//[1]Reserva [2]Garantia Estendida [3]Servi็o
Static lEndFis   := GetNewPar("MV_SPEDEND",.F.) //Se estiver como F refere-se ao endere็o de Cobran็a se estiver T  ao  endere็o de Entrega.
Static lRetrNFCe := .F.
Static oXML 	 := NIL //Utilizada para capturar dados da nfce
Static aMVTSS2	 := {}
Static aItensNFCe:= Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบClass     ณLJNFCE         บAutor  ณVendas CRM     บ Data ณ  01/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบMetodos   ณ New()                                                      บฑฑ
ฑฑบ          ณ ClassName()                                                บฑฑ
ฑฑบ          ณ AddGrupo()                                                 บฑฑ
ฑฑบ          ณ DelGrupo()                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObs.:     ณ A ideia dessa classe ้ de ter todos os grupos (de acordo   บฑฑ
ฑฑบ          ณ com o documento tecnico) da nfc-e instanciadas neste unico บฑฑ
ฑฑบ          ณ objeto por venda, para facilitar a impressใo da NFC-e      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA / SIGAFRT                                         บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class LJNFCE

	Data aGrpA				//A. Dados da Nota Fiscal eletr๔nica
	Data aGrpB				//B. Identifica็ใo da Nota Fiscal eletr๔nica
	Data aGrpC				//C. Identifica็ใo do Emitente
	Data aGrpE				//E. Identifica็ใo do Destinatแrio
	Data aGrpH				//H. Detalhamento de Produtos e Servi็os da NF-e
	Data aGrpW				//W. Total da NF-e
	Data aGrpX				//X. Informa็๕es do Transporte da NF-e
	Data aGrpYA				//YA. Formas de Pagamento
	Data cClassName			//Nome da classe

	Method New()			//Metodo construtor
	Method ClassName()		//Nome da classe
	Method AddGrupo()		//Incluir grupo no objeto da NFCE
	Method DelGrupo()		//Exclui grupo no objeto da NFCE

EndClass

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบMetodo    ณNew            บAutor  ณVendas CRM     บ Data ณ  01/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Metodo construtor da classe LJNFCE                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1 - Objeto da classe LJNFCE                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA / SIGAFRT                                         บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method New() Class LJNFCE

	Self:aGrpA	:= Nil	   		//A. Dados da Nota Fiscal eletr๔nica
	Self:aGrpB	:= Nil	  		//B. Identifica็ใo da Nota Fiscal eletr๔nica
	Self:aGrpC	:= Nil	   		//C. Identifica็ใo do Emitente
	Self:aGrpE	:= Nil	   		//E. Identifica็ใo do Destinatแrio
	Self:aGrpH	:= Nil	   		//H. Detalhamento de Produtos e Servi็os da NF-e
	Self:aGrpW	:= Nil			//W. Total da NF-e
	Self:aGrpX	:= Nil			//X. Informa็๕es do Transporte da NF-e
	Self:aGrpYA	:= {}			//YA. Formas de Pagamento
	Self:cClassName	:= "LJNFCE"	//Nome da classe

Return Self

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบMetodo    ณClassName     บAutor  ณVendas CRM      บ Data ณ  01/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Metodo para retornar o nome da classe                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1 - String com o nome da classe LJNFCE                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA / SIGAFRT                                         บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method ClassName() Class LJNFCE
Return Self:cClassName

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบMetodo    ณAddGrupo      บAutor  ณVendas CRM      บ Data ณ  01/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Metodo adicionar o objeto (grupo) que compoem o objeto     บฑฑ
ฑฑ           ณ de NFC-e (LJNFCE)                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA / SIGAFRT                                         บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method AddGrupo(oObjGrp) Class LJNFCE
	Local cClasse := oObjGrp:ClassName()

	Do Case
	Case cClasse == "LJNFCEPAG"
		aAdd(Self:aGrpYA, oObjGrp)

	End Case

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบMetodo    ณDelGrupo      บAutor  ณVendas CRM      บ Data ณ  01/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Metodo para deletar o objeto (grupo) que compoem o objeto  บฑฑ
ฑฑ           ณ de NFC-e (LJNFCE)                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA / SIGAFRT                                         บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method DelGrupo(cGrupo) Class LJNFCE

	cGrupo := UPPER(AllTrim(cGrupo))

	Do Case
	Case cGrupo == "LJNFCEPAG"
		Self:aGrpYA := {}

	End Case

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบClass     ณLJNFCEPAG      บAutor  ณVendas CRM     บ Data ณ  01/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบMetodos   ณ New()                                                      บฑฑ
ฑฑบ          ณ ClassName()                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObs.:     ณ Esta classe representa o grupo YA (de acordo com o doc.    บฑฑ
ฑฑบ          ณ tecnico) referente as formas/valores de pagamento          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA / SIGAFRT                                         บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class LJNFCEPAG
	
	Data cForma			//Forma de pagemento
	Data cValor			//Valor da forma de pagamento
	Data cAdmFin		//Administradora Financeira
	Data cIDCartao		//ID do cartใo
	Data cClassName		//Nome da classe

	Method New()		//Metodo construtor
	Method ClassName()	//Nome da classe

EndClass

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบMetodo    ณNew            บAutor  ณVendas CRM     บ Data ณ  01/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Metodo construtor da classe LJNFCEPAG                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1 - Objeto da classe LJNFCEPAG                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA / SIGAFRT                                         บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method New(cForma, cValor, cAdmFin, cIdCartao) Class LJNFCEPAG

	Self:cForma		:= cForma
	Self:cValor		:= cValor
	Self:cAdmFin	:= cAdmFin
	Self:cIdCartao	:= cIdCartao
	Self:cClassName	:= "LJNFCEPAG"

Return Self

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑบMetodo    ณClassName     บAutor  ณVendas CRM      บ Data ณ  01/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Metodo para retornar o nome da classe                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1 - String com o nome da classe LJNFCEPAG               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA / SIGAFRT                                         บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Method ClassName() Class LJNFCEPAG
Return Self:cClassName


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLjNfceGeraบAutor  ณVendas Cliente      บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Realiza todo o processo da NFC-e, aciona rotinas para:     บฑฑ
ฑฑบ          ณ Gerar XML, Envio do XML para TSS e Impressao DANFE         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณExpL := LjNfceGera( ExpC1, ExpC2, @ExpC3, ExpL1)			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ	ExpC1 - cL1Fil - Filial para posicionar SL1    			  บฑฑ
ฑฑบ				ExpC2 - cL1Num - Numero do Orcamento para posicionar SL1  บฑฑ
ฑฑบ				ExpC3 - @cChvNFCe - Guarda por referencia chave da NFCe   บฑฑ
ฑฑบ				ExpL1 - lReTrans - Sinaliza nova tentativa de envio NFCe  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1 - Se realizou todo o processo: Envio+Impressao 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LjNFCeGera( cL1Fil, cL1Num, cChvNFCe, lReTrans, lDanfePad, cMsgErro, lNFCeTSS, cProtNFCe, cSituaNFCE, cNovoDoc )

	Local cXml 			:= ""
	Local cXmlProt		:= ""
	Local aAreaSL1		:= SL1->(GetArea())
	Local aAreaSL2		:= SL2->(GetArea())
	Local aAreaSL4		:= SL4->(GetArea())
	Local nRet			:= -1
	Local nRetImp		:= -1 //Retorno da impressora
	Local lPosiciona	:= .T.	//Sinaliza quando SL1 posicionado em registro diferente da Venda Atual, evitando Seek quando ja posicionado (houve situacao em ambiente de cliente onde o Seek falha quando ja posicionado)
	Local lMVLJGRVON	:= SuperGetMV("MV_LJGRVON",,.T.)
	Local lPOS			:= Iif(ExistFunc("STFIsPOS"), STFIsPOS(), .F.)	//indica se eh TOTVS PDV
	Local aRetAux		:= {}
	Local lTSSComOk		:= .F.
	Local cEstSM0		:= IIf(!lEndFis, SM0->M0_ESTCOB, SM0->M0_ESTENT)
	Local cL1Hora 		:= FwTimeUF(cEstSM0)[2]
	Local cRetSEFAZ		:= ""								//protocolo de autoriza็ใo|codigo de resposta|descri็ใo da resposta do SEFAZ
	Local lL1RETSFZ		:= SL1->(ColumnPos("L1_RETSFZ")) > 0	//campo o qual serแ gravado as informa็๕es de retorno da SEFAZ
	Local oXMLProt		:= Nil								//objeto da classe TXMLManager o qual contem o XML de retorno da SEFAZ jแ instanciado	

	DEFAULT cL1Fil		:= ""	//L1_Filial para posiciona SL1
	DEFAULT cL1Num		:= ""   //L1_Num para posiciona SL1
	DEFAULT cChvNFCe    := ""   //Guarda chave para armazenar na SL1
	DEFAULT lReTrans	:= .F.	//Sinaliza que esta retransmitindo para atualiza a Chave na SL1
	DEFAULT lDanfePad	:= .T.	//mantido por questao de retrocompatibilidade
	DEFAULT cMsgErro	:= ""
	DEFAULT lNFCeTSS	:= .T. //Transmissใo por TSS
	DEFAULT cProtNFCe 	:= "" //Protocolo nfc-e
	DEFAULT cSituaNFCE	:= "" //Situa็ใo da NFCE
	DEFAULT cNovoDoc	:= "" //Novo documento da NFCE

	If Empty(cL1Hora)
		cL1Hora := Time()
	EndIf

//iniciamos os vetores estaticos do LOJNFCE (al้m disso, verificamos a comunica็ใo com o servidor TSS)
	If lNFCeTSS
		//Transmissใo de NFCE pelo TSS, sempre validem esse cenแrio, pode haver NFCE nใo transmitida pelo TSS
		If LjGetMVTSS()[1]	//verificamos se hแ conexใo com o servidor TSS
			// Verifica se pode emitir NFC-e com a versao configurada no TSS
			lTSSComOk := NT2016002()
			
			//Verifica se a UF permite emissao de NFC-e na modalidade 9-Conting๊cia Offline
			If lTSSComOk
				lTSSComOk := LjNFCeMod9()
			EndIf		
		Else
			cMsgErro := "Nใo hแ conexใo com o servidor TSS. Verifique as configura็๕es."
			lTSSComOk := .F.
		EndIf
	Else
		//Transmissใo da NFCE pela lib de impressora, sempre validem esse cenแrio
		lTSSComOk := .T.
	EndIf
	
	If Len(cMsgErro)>0
		LjGrvLog(cL1Num, "Mensagem de Erro: ", cMsgErro)
	EndIf
	
	LjGrvLog(cL1Num,"Envio da NFC-e para o SEFAZ ",lTSSComOk)
	
	If lTSSComOk	
			
		//Posiciona cabecalho da venda, demais tabelas(L2,L4) sao posicionadas na geracao do XML
		If ((SL1->L1_FILIAL + SL1->L1_NUM) <> ( cL1Fil+cL1Num ))
			lPosiciona := .F.
			DbSelectArea("SL1")
			SL1->(DbSetOrder(1))     // L1_FILIAL + L1_NUM
		EndIf
		
		If lPosiciona .OR. SL1->( DbSeek(cL1Fil+cL1Num) )
	
			//Blindagem NFC-e
			If LjBldValid(0,@cMsgErro)

				RecLock( "SL1", .F. )
				Replace SL1->L1_HORA with cL1Hora //Atualiza sempre a hora antes de transmitir para que nao ocorra problema de diferenca de limite de minutos
				SL1->( MsUnlock() )
	
				//obtem a chave eletronica da NFC-e
				cChvNFCe := LjChvNFCe()
		
				LjGrvLog(cL1Num,"Chave eletronica obtida da NFC-e",cChvNFCe)
	
				//Monta XML na NFCe
				cXML := LjNFCeXML(cChvNFCe)
	
				LjGrvLog(cL1Num,"CABECALHO XML",SubStr(cXML,1,len(cXML)-AT("<prod>",cXML)))
				LjGrvLog(cL1Num,"Transmitindo a NFC XML",SubStr(cXML,AT("<prod>",cXML)))
				LjGrvLog(cL1Num,"Transmitindo a NFC XML Completo",cXML)
		
				//Comunica com TSS e transmite a Nota
				nRet := LjNFCeEnvia( @cXML, @cXMLProt, @cMsgErro,  lNFCeTSS, @cChvNFCe, @cProtNFCe, @cSituaNFCE, @cNovoDoc )
				
				LjGrvLog(cL1Num,"NFC XML Completo apos a transmissao da Nota",cXML)
				LjGrvLog(cL1Num,"Apos Transmissao da Nota",nRet)
		
				conout( "COMUNICACAO COM O TSS = " + cValToChar(nRet) )
			
			EndIf

		Else
			If !IsBlind()
				MsgStop(STR0001 + cL1Fil + STR0002 + cL1Num)	//"NFC-e LjNfceGera: Nao localizou registro na tabela SL1. L1_FILIAL:"   # //" - L1_NUM:"
			Else
				Conout(STR0001 + cL1Fil + STR0002 + cL1Num)		//"NFC-e LjNfceGera: Nao localizou registro na tabela SL1. L1_FILIAL:"   # //" - L1_NUM:"
				Help( ,, "NFCEORC404",, STR0001 + cL1Fil + STR0002 + cL1Num, 1, 0 )
			EndIf
		EndIf
	EndIf

	If lTSSComOk .AND. nRet == 1	//NFC-e processada com sucesso

		/*
		Se a nota foi transmitida na modalidade NORMAL, alimentamos o campo L1_RETSFZ com		
		N๚mero do Protocolo da NFC-e|C๓digo do status da resposta|Descri็ใo literal do status da resposta
		*/
		If lL1RETSFZ .AND. !Empty(cXMLProt)
			LJGrvLog(cL1Num, "XML retornado pela SEFAZ", cXMLProt)

			//converte o XML de retorno do SEFAZ em um objeto da classe TXML Manager
			aRetAux := LjXMLC2O(cXMLProt, "ns")
			If aRetAux[1]				
				oXMLProt := aRetAux[2]

				//As informacoes serao separadas por "|"
				cRetSEFAZ := oXMLProt:XPathGetNodeValue( "/ns:protNFe/ns:infProt/ns:nProt" ) + "|"	// N๚mero do Protocolo da NFC-e
				cRetSEFAZ += oXMLProt:XPathGetNodeValue( "/ns:protNFe/ns:infProt/ns:cStat" ) + "|"	// C๓digo do status da resposta
				cRetSEFAZ += oXMLProt:XPathGetNodeValue( "/ns:protNFe/ns:infProt/ns:xMotivo" )		// Descri็ใo literal do status da resposta

				FreeObj(oXMLProt)	//elimina o objeto da memoria
			Else
				LJGrvLog(cL1Num, "Falha ao converter o XML retornado pela SEFAZ")
			EndIf
		EndIf

	//Grava a chave
		LjGrvLog(cL1Num,"Atualiza a chave L1_KEYNFCE. Registro posicionado na SL1: " + SL1->L1_FILIAL+"|"+SL1->L1_NUM, cChvNFCe)
		If RecLock( "SL1", .F. )
			Replace SL1->L1_KEYNFCE with cChvNFCe
			
			If lL1RETSFZ .AND. !Empty(cRetSEFAZ)
				Replace SL1->L1_RETSFZ with cRetSEFAZ
			EndIf

			If NMODULO == 12
				Replace SL1->L1_SITUA with "T3" //T3=Processou a NFC-e (TSS)
			EndIf

			SL1->( MsUnlock() )

		Else
			LjGrvLog( cL1Num, "Falha ao reservar o registro para gravacao dos campos L1_KEYNFCE e/ou L1_RETSFZ" )
		EndIf

	// Indica se a DANFE sera impressa		
		If lPos
			If ExistFunc("STFShowMessage")
				lDanfePad := STFShowMessage(ProcName(1))
			EndIf
		
			If ValType(lDanfePad) == "U"
				lDanfePad := !( isBlind() )
			Endif
		Else
		// A DANFE somente sera impressa se houver interface com usuario
			lDanfePad := !( isBlind() )
		EndIf
		
		If lNFCeTSS .AND. ExistFunc("U_LjRDnfNfce") //Tivemos problema devido ao IXBLOG, portanto chame como U_XXX
			aRetAux := U_LjRDnfNfce(cXML, cXMLProt, cChvNFCe, lDANFEPad )
			If Len(aRetAux) > 0
				If ValType(aRetAux[1]) <> "L"
					aRetAux[1] = .T.
				EndIf
                
				nRetImp := Iif(aRetAux[1] , 0 , -1)

				If Len(aRetAux) > 1 .And. ValType(aRetAux[2]) == "C"
					cChvNFCe := aRetAux[2]
				EndIf
			Else
				nRetImp := -1
			EndIf
		Else

			If lNFCeTSS
				nRetImp := IIF( LjNFCeDANFE(cXml, cXmlProt,@cChvNFCe, lDanfePad), 0, -1 )
			Else
				nRetImp := 0
				nRet 	:= 1 //LjDDanfeNFCe
			EndIf
	
		EndIf
		
		//Parametro que determina se a impressao do comprovante de NFC-e eh obrigatorio para poder concluir a venda.
		If SuperGetMV("MV_NFCEIMP",, 1) == 2 //Impressao do comprovante de NFC-e da venda: 1=Opcional; 2=Obrigatorio;
			If nRetImp == 0 
				nRet := 1 //Sucesso
			Else
				nRet := 0 //Problema
			EndIf
		EndIf
		
		LjGrvLog(cL1Num,"Resultado da impressao da Danfinha",nRetImp)
		LjGrvLog(cL1Num,"Chave eletronica da NFC-e",cChvNFCe)

	//se houver Garantia Estendida na venda, realiza a impressใo do termo
		If nRet == 1 .AND. aTotNaoFis[2] > 0
			LjGrvLog(cL1Num,"Realiza as operacoes referente a Garantia Estendida",cChvNFCe)
			LjNFCeGE(3)
		EndIf
	Else
		/*
		nRet =  0	"NFC-e NAO houve comunicacao com o TSS"
		nRet = -1	"NFC-e Rejeitada
		*/
		lMsErroAuto := .T.
	
		//soh eh necessario gravar a chave, quando houver a transmissao para o TSS
		If nRet == 0
			LjGrvLog(cL1Num,"Limpa a Chave eletronica da NFC-e - Antes",cChvNFCe)
			cChvNFCe := ""
			LjGrvLog(cL1Num,"Limpa a Chave eletronica da NFC-e - Depois",cChvNFCe)
		EndIf
		//Verifica se o controle de cancelamento/inutilizacao de NFC-e sera pela tabela (SLX) ou sera pelo antigo tratamento (SL1)
		If !( SLX->(ColumnPos("LX_MODDOC")) > 0 .And. ExistFunc("Lj7SLXDocE") .And. ;
			IF(NMODULO==23,IF(lPOS,ExistFunc("STBChkInut") .And. STBChkInut(),ExistFunc("F271GInuti")),.T.) )
			//Agora com o novo conceito de incluir os dados do orcamento na SLX para que seja feito o cancelamento/inutilizacao da numeracao da NFCE, 
			//este trecho somente tem sentido quando nao existir o campo LX_MODDOC.
			//Com este novo tratamento o orcamento nao eh mais cancelado, ou seja, este continua disponivel para finalizar a venda novamente
			//e a numeracao da NFC-e apenas que eh inutilizada.  
			RecLock( "SL1", .F. )
			Replace SL1->L1_STORC with "A"
			Replace SL1->L1_NUMORIG with ""
			SL1->( MsUnlock() )
		EndIf

	EndIf

	//Quando retransmitindo a NFC-e, deve atualizar a chave e o L1_SITUA para processar GrvBatch
	If nRet == 1 .AND. lReTrans
		LjGrvLog(cL1Num,"Vai atualizar a chave L1_KEYNFCE",cChvNFCe)
		LjGrvLog(cL1Num,"SL1 posicionado no EOF?",SL1->(EoF()))
		LjGrvLog(cL1Num,"Registro da SL1",SL1->L1_FILIAL+"|"+SL1->L1_NUM)
		RecLock( "SL1", .F. )
		Replace L1_KEYNFCE with cChvNFCe
		If !lMVLJGRVON
			Replace L1_SITUA with "RX"
		EndIf
		SL1->( MsUnlock() )
	EndIf	

	//Restaura Area                    
	RestArea( aAreaSL1 )
	RestArea( aAreaSL2 )
	RestArea( aAreaSL4 )
	
	// reseta as variaveis estaticas com os dados do TSS
	LjNFCeClr(1)
	
	LjGrvLog(cL1Num,"Retorno da funcao LjNFCeGera",nRet)

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLjNfceEnviaบAutor ณVendas Cliente      บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Envia Xml para o TSS via Web Service					      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ	ExpC1 - cXml - Parametro por referencia, a regra da Nfc-e บฑฑ  
ฑฑบ				estabele que deve ser considerado o Xml de retorno(Sefaz) บฑฑ
ฑฑบ				para gerar a Danfe.										  บฑฑ
ฑฑบ				ExpC2 - cXmlProt - Parametro por referencia,separara o    บฑฑ
ฑฑบ				protocolo de autorizacao da Nota, para tratar contingenciaบฑฑ
ฑฑบ				ExpL3 - lNFCETESS - Transmissใo por TSS                   บฑฑ
ฑฑบ				ExpC4 - cNFCeKey - Chave NFCe mobile                      บฑฑ
ฑฑบ				ExpC5 - cNFCeProt - Protocolo NFCe mobile                 บฑฑ
ฑฑบ				ExpC6 - cSituaNFCE - Status Transmissใo NFCe  mobile      บฑฑ
ฑฑบ				ExpC7 - cNovoDoc - Numero da NFCe Mobile                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1 - Se conseguiu enviar para o TSS(WebService) 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjNFCeEnvia( cXML, cXMLProt, cMsgErro ,lNFCeTSS, cNFCeKey, cNFCeProt, cSituaNFCE, cNovoDoc)

	Local cID			:= ""		//ID para facilitar localiza็ใo da nota no TSS
	Local nRet			:= -1		//Define retorno: -1 = Rejeicao (Quando rejeicao o numero da NFCe pode ser reutilizado), 0 = Nota Enviada mas nใo confirmada(lSucesso = .F.), deve-se realizar o cancelamento ou inutilizacao,  1 = Nota Enviada com Sucesso e Retorno do TSS lSucesso .T.
	Local cIdEnt		:= ""		//(Tabela:SPED001 do TSS)
	Local cURL			:= ""
	Local lEnvia		:= .T.
	Local lSucesso		:= .F.		//Sinaliza se NFC-e foi transmitida com sucesso
	Local lRejeicao		:= .F.		//Sinaliza se houve rejeicao
	Local lRet			:= .F.		//Retorno l๓gico
	Local lMobile 		:= IIF(ExistFunc("STFIsMobile") .AND. STFIsMobile(), .t. ,.F.)
	Local cDoc 			:= SL1->L1_DOC //Numero da NFCe
	Local cSerie 		:= SL1->L1_SERIE //Serie da NFCe
	Local cError 		:= ""	//Erro
	Local cWarning 		:= ""	//Aviso
	Local aNotas		:= {} 	//Array de Notas
	Local lTSSDemoOff 	:= .F.	//Parametro TSS demo (off-line)
	Local cMobNFCETSS 	:= "0"	//Tipo do TSS mobile
	Local aAreaSL1 		:= {}	//WorkArea SL1
	Local aAreaSL2 		:= {}	//WorkArea SL2
	Local aAreaSL4 		:= {}	//WorkArea SL4
	Local nNewRecno		:= 0	//Rehistro
	Local cCodErro		:= ""	//C๓digo do Erro
	Local cProcedim		:= ""	//Solu็ใo do procedimento para o usuแrio

	DEFAULT cXml 		:= ""
	DEFAULT cXmlProt 	:= ""
	DEFAULT cMsgErro	:= ""
	DEFAULT lNFCeTSS 	:= .T.
	DEFAULT cNFCeKey 	:= ""
	DEFAULT cNFCeProt	:= ""
	DEFAULT cNovoDoc	:= ""

	PRIVATE	oWS		 	:= nil		//deve ser private para utilizar o comando Type() para validar conteudo

	cMobNFCETSS	:= STFGetCfg("cMobNFCETSS", "0")
	lTSSDemoOff := IIF(ValType(cMobNFCETSS)="U", .F., cMobNFCETSS == "9")

	cID	 := SL1->L1_SERIE+SL1->L1_DOC //composicao do ID(chave interna para identifica็ใo do registro no TSS)

	If lNFCeTSS

		cIdEnt := LjTSSIDENT("65")

		If lTSSDemoOff .AND. ValType(cIdEnt) == "U"
			cIdEnt := DtoS( Date() )
		EndIf

		If cIdEnt <> Nil
	
			While lEnvia
			
				lEnvia	:= .F.
				cURL   	:= PadR(GetNewPar("MV_NFCEURL","http://"),250)
			
				oWS													:= WSNFESBRA():new()
				oWS:_URL											:= AllTrim(cURL)+"/NFESBRA.apw"
				oWS:cUSERTOKEN										:= "TOTVS"
				oWS:cID_ENT											:= cIdEnt
				oWS:oWSREMESSA3ENVNOTAS								:= wsClassNew( "NFESBRA_REMESSA3ENVNOTAS" )
				oWS:oWSREMESSA3ENVNOTAS:oWSNOTAS					:= wsClassNew( "NFESBRA_ARRAYOFREMESSA3ENVNOTA" )
				oWS:oWSREMESSA3ENVNOTAS:oWSNOTAS:oWSREMESSA3ENVNOTA	:= {}
				aAdd( oWS:oWSREMESSA3ENVNOTAS:oWSNOTAS:oWSREMESSA3ENVNOTA, wsClassNew( "NFESBRA_REMESSA3ENVNOTA" ) )
				aTail( oWS:oWSREMESSA3ENVNOTAS:oWSNOTAS:oWSREMESSA3ENVNOTA ):cID		:= cID
				aTail( oWS:oWSREMESSA3ENVNOTAS:oWSNOTAS:oWSREMESSA3ENVNOTA ):cMODELO	:= "65"
				aTail( oWS:oWSREMESSA3ENVNOTAS:oWSNOTAS:oWSREMESSA3ENVNOTA ):cXML		:= cXml
			
			//Nใo ้ demo NFCe
				If !lTSSDemoOff
					lRet := oWS:REMESSA3()
				Else
					lRet := .T.
					lSucesso := .T.

					cXml 		:= cXML
					cXmlProt	:= cxm
				EndIf

				If ValType(lRet) <> "L" .OR. !lRet
					lRet := .F.
				
					If Empty( GetWscError(3) )
						cMsgErro := GetWscError(1)
					Else
						cMsgErro := GetWscError(3)
					EndIf
				
					If !IsBlind()
					//"NFC-e: Nใo foi possํvel transmitir NFC-e(Conexใo TSS)"  ## //"SIM" ## "NรO" //"Deseja tentar novamente?"
						If Aviso( STR0004, cMsgErro, {STR0006,STR0007} ) == 1
							lEnvia := .T.
						Else
							lEnvia := .F.
						EndIf
					Else
						conout(STR0004, cMsgErro)	//"NFC-e: Nใo foi possํvel transmitir NFC-e(Conexใo TSS)"
						Help( ,,"NFCETSS",, STR0004 + cMsgErro, 1, 0 )
					EndIf
				EndIf
	
			EndDo
	
			If lRet	 .AND. !lTSSDemoOff
		         
			//Verifica se a transmissใo da NFC-e foi com Sucesso, quando ocorre erro, a (Propriedade foi adicionada na versใo 2.28)
				If Type("oWS:oWSREMESSA3RESULT:OWSNOTAS:OWSREMESSA3RETNOTA[1]:LSUCESSO") == "L"
					lSucesso := oWS:oWSREMESSA3RESULT:OWSNOTAS:OWSREMESSA3RETNOTA[1]:LSUCESSO
				Else
					If !IsBlind()
						MsgStop(STR0023)	//'NFC-e: TSS (TOTVS Service Sped) nใo possui a propriedade LSUCESSO. Verifique  a versใo do TSS(2.28 ou superior).'
					Else
						Conout(STR0023)		//'NFC-e: TSS (TOTVS Service Sped) nใo possui a propriedade LSUCESSO. Verifique  a versใo do TSS(2.28 ou superior).'
						Help( ,, "NFCETSSLSU",, STR0023, 1, 0 )
					EndIf
				EndIf
					
			//Somente possui objeto de rejei็ใo quando ocorre erro(Exemplo: Schema XML, fuso horแrio)
				If Type("oWS:oWSREMESSA3RESULT:oWSNOTAS:oWSREMESSA3RETNOTA[1]:oWSREJEICAO") == "O"
	
					lRejeicao := .T.
					cCodErro := oWS:oWSREMESSA3RESULT:oWSNOTAS:oWSREMESSA3RETNOTA[1]:oWSREJEICAO:cCodigo
					cMsgErro := oWS:oWSREMESSA3RESULT:oWSNOTAS:oWSREMESSA3RETNOTA[1]:oWSREJEICAO:cDescricao
					cProcedim := ""
					
					If Len(Alltrim(cCodErro)) >= 2
						cProcedim := LjNfceMsPr(cCodErro)
					EndIf
				
					If !IsBlind()
						Aviso( STR0008+STR0010+cID, cMsgErro+cProcedim, {STR0009},3 )	//"NFC-e: Nใo foi possํvel transmitir NFC-e (Rejei็ใo TSS)"  ## "ID:" ## //"OK"
					Else
						Conout( STR0008 + STR0010 + cID, cMsgErro+cProcedim )			//"NFC-e: Nใo foi possํvel transmitir NFC-e (Rejei็ใo TSS)"  ## "ID:"
						Help( ,, "NFCEREJ",, STR0008 + STR0010 + cID + cMsgErro+cProcedim, 1, 0 )
					EndIf
					LjGrvLog( SL1->L1_NUM, "Rejei็ใo TSS: C๓digo " + cCodErro )
					LjGrvLog( SL1->L1_NUM, "Rejei็ใo TSS: Descri็ใo - " + cMsgErro )
	            
				ElseIf Type("oWS:oWSREMESSA3RESULT:oWSNOTAS") == "U" //Nใo retorna objeto da Nota quando ocorre erro
			
					lRejeicao := .T.
				
					If !IsBlind()
						Aviso( STR0011,"oWS:oWSREMESSA3RESULT:oWSNOTAS = Null",{"Ok"},3)		//"NFC-e: Nใo foi possํvel transmitir NFC-e (Sem Objeto oWSNOTAS)"
					Else
						conout( STR0011,"oWS:oWSREMESSA3RESULT:oWSNOTAS = Null")				//"NFC-e: Nใo foi possํvel transmitir NFC-e (Sem Objeto oWSNOTAS)"
						Help( ,, "NFCESEMNOT",, STR0008 + STR0010 + cID + "oWS:oWSREMESSA3RESULT:oWSNOTAS = Null", 1, 0 )
					EndIf
						
				Else
				//Atualiza XML, impressใo deve ser realizada com base no XML de Retorno
					cXML 		:= oWS:oWSREMESSA3RESULT:oWSNOTAS:OWSREMESSA3RETNOTA[1]:CXMLSIG
					cXMLProt	:= oWS:oWSREMESSA3RESULT:oWSNOTAS:OWSREMESSA3RETNOTA[1]:CXMLPROT
				
				//Valida a existencia do XML de retorno para nao ocasionar ERROR-LOG na impressao
					If Empty(cXML)
						lRejeicao 	:= .T.
						cMsgErro	:= "Nใo foi possํvel obter o XML de retorno"

						If !IsBlind()
							Aviso( "NFC-e: Nใo foi possํvel obter o XML de retorno. Verifique se a Entidade estแ configurada corretamente." + STR0010 + cID, cMsgErro, {"Ok"},3)
						Else
							conout( "NFC-e: Nใo foi possํvel obter o XML de retorno. Verifique se a Entidade estแ configurada corretamente." + STR0010 + cID, cMsgErro)
							Help( ,, "NFCESEMXML",, "NFC-e: Nใo foi possํvel obter o XML de retorno. Verifique se a Entidade estแ configurada corretamente." + STR0010 + cID + cMsgErro, 1, 0 )
						EndIf
					EndIf
	
				EndIf
	
			EndIf
		EndIf

	Else
	//Transmissใo Lib Perif้rico
		If !lMobile .OR. ( GetPvProfString("Log", "LogEcf", "0", IIF(lMobile,  "", GetClientDir()) + "TOTVSAPI.INI") = "1")
			nHdltmp := FCREATE("NFCE_"+StrTran(Alltrim(cId),space(1),"_")+".xml")
			FWrite( nHdltmp, cXML)
			FClose(nHdltmp)
		EndIf
	
		cXmlProt := ""
	
		nHdltmp := 0
	
		oXML := NIL
		oXML := XmlParser(cXML, "_", @cError, @cWarning)
	
		If Empty(cError) .and. ValType(oXML) == "O"

			nRet := STWSNFCE(oXML, @cDoc, @cSerie, @cNFCeKey, @cNFCeProt)

			If !Empty(cSerie) .AND. Val(cSerie) <> Val(SL1->L1_SERIE)
				LjGrvLog(SL1->L1_NUM, "Erro na s้rie da NFCe")
				STFMessage("LjNFCeEnvia", "STOP", STR0044) //"Erro na s้rie da NFCe"
				STFShowMessage("LjNFCeEnvia")
				nRet := -1
			Else
			//Houve um incremento de numera็ใo de Nota, 
			//devido ao servi็o cair ap๓s a abertura do CF e o encerramento
				If Val(cDoc) > Val(SL1->L1_DOC)
					cNovoDoc := cDoc
				
					aNotas := { { "", SL1->L1_DOC}}
		
					aAreaSL1 := SL1->(GetArea())
					aAreaSL2 := SL2->(GetArea())
					aAreaSL4 := SL4->(GetArea())
				
					LjGrvLog(SL1->L1_NUM, " gerando numeracao inutilizada origem " + SL1->(L1_FILIAL+L1_NUM) + " doc " + SL1->L1_DOC + " doc ncfce " + cDoc)
				
					While Val(aNotas[1][2]) < Val(cDoc)
		
					//Implementar duplica็ใo do or็amento
				
					//Replicar tabelas da venda (SL1, SL2 e SL4), seu retorno ้ o recno do novo registro na tabela SL1
						If ExistFunc("F271GCopyVenda")

							nNewRecno := F271GCopyVenda(SL1->(L1_FILIAL+L1_NUM))
							SL1->(DBGoTo( nNewRecno ))
					
						//Altera campos chaves para o cancelamento da NFC-e (nota) atual que foi rejeitada (registro novo ["copia"])
							RecLock("SL1", .F.)
							SL1->L1_SITUA := "I8" //NFCe intulizada
							SL1->( MsUnLock() )

							LjGrvLog(SL1->L1_NUM, " gerando numeracao inutilizada " + SL1->(L1_FILIAL+L1_NUM) + " doc " + SL1->L1_DOC + " doc ncfce " + cDoc)

							aNotas := {}
							LjxDNota( SL1->L1_SERIE, 3, .F., 1, @aNotas )

						EndIf
					
					EndDo
				
					RestArea(aAreaSL1)
					RestArea(aAreaSL2)
					RestArea(aAreaSL4)

				//Joga a numera็ใo com zeros para seguir modelo do loja
					If Val(aNotas[1][2]) == Val(cDoc)
						cNovoDoc := aNotas[1][2]
					EndIf
					LjGrvLog(SL1->L1_NUM, " Gerado numeracao inutilizada origem " + SL1->(L1_FILIAL+L1_NUM) + " doc " + SL1->L1_DOC + " doc ncfce " + cDoc)
				
				EndIf

			EndIf

			If nRet == 0 .OR. nRet == 2 .OR. nRet == 3
				lRet := .T.
				lSucesso := .T.
				cSituaNFCE := Str(nRet,1)
			EndIf
		EndIf

		If oXML <> NIL
			oXML := FreeObj(oXML)
			oXML := NIL
		EndIf

	EndIf

	If lRejeicao
		nRet := -1
	ElseIf !lSucesso
		nRet := 0
	ElseIf lSucesso .AND. !lRejeicao
		nRet := 1
	EndIf
	
	LjGrvLog( SL1->L1_NUM, "XML RETORNO TSS " + cXML )
	
	If !empty(cMsgErro)
		LjGrvLog( SL1->L1_NUM, "Houve um erro " + cMsgErro )
	EndIf
	
Return nRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณLjNFCeDANFEบAutor ณVendas Cliente      บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Imprime Danfe(Vulgo: Danfinha)						      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1 - Se conseguiu Imprimir						 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function LjNFCeDANFE( cXML, cXMLProt, cChvNFCe, lDANFEPad )
	Local cChave		:= ""
	Local nX			:= 0
	Local nY			:= 0
	Local aFormas		:= {}
	Local lRet			:= .T. //Retorna se conseguiu transmitir a Nota, nใo deve retornar erro caso ocorra problema de impressao
	Local lCondensa		:= SuperGetMV("MV_LJCONDE",,.T.)
	Local cCgcCli		:= ""
	Local cTexto		:= ""
	Local cCrLf			:= Chr(10)
	Local cTagCondIni	:= Iif(lCondensa, TAG_CONDEN_INI , "")
	Local cTagCondFim	:= IIf(lCondensa, TAG_CONDEN_FIM , "")
	Local cTracejado 	:= IIf(lCondensa, "--------------------------------------------------------", "-------------------------------")
	Local cLinha		:= TAG_CENTER_INI + cTagCondIni + cTracejado + cTagCondFim + TAG_CENTER_FIM + cCrLf

	Local cImpressora	:= ""
	Local cPorta		:= ""
	Local cKeyQrCode	:= ""
	Local cTextoTemp	:= ""
	Local lContigen 	:= .T. 								//Sinaliza emissao em modo de contingencia
	Local cProtAuto		:= ""								//Chave de Autorizacao
	Local cAmbiente		:= ""
	Local cDtHoraAut	:= ""
	Local lL2TotImp		:= SL2->(ColumnPos ("L2_TOTIMP")) > 0
	Local nTotImpNCM	:= 0
	Local nTotVLRNCM	:= 0
	Local nItemQtde		:= 0
	Local nItemUnit		:= 0
	Local nItemTotal	:= 0
	Local nItemDesc		:= 0
	Local nTotDesc		:= 0
	Local nTotAcresc	:= 0								//somatoria do acrescimo da venda (frete)
	Local nDecVRUNIT	:= TamSX3("L2_VRUNIT")[2]			//quantidade de casas decimais a serem impressas no campo VlUnit do DANFE
	Local cInscMun		:= ""

	Local aEmitNfce		:= {}								//dados do emitente
	Local aIdNfce		:= {}								//dados de Identificacao da Nfc-e
	Local aPagNfce		:= {}								//dados dos pagtos
	Local aTotal		:= {}								//Totais(NF,Desconto,ICMS...)

	Local nSaltoLn		:= SuperGetMV("MV_FTTEFLI",, 1)		// Linha pula entre comprovante
	Local lGuil			:= SuperGetMV("MV_FTTEFGU",, .T.)	// Ativa guilhotina

	Local lLj7084		:= .T.								// retorno do PE LJ7084
	Local lPOS			:= Iif(ExistFunc("STFIsPOS"), STFIsPOS(), .F.)
	Local nContItImp	:= 0								//Contador de itens a serem impressos
	Local aInfCpl		:= {}								//vetor com as mensagens que possuem quebra de linha
	Local nInfCpl		:= 0								//quantidade de quebra de linhas
	Local nMVNFCEDES	:= SuperGetMV("MV_NFCEDES",, 0)	// Exibe ou nใo desconto por item na DANFE NFC-e
	Local lTSSDemoOff 	:= .F.//Parametro TSS demo (off-line)
	Local cMobNFCETSS 	:= "0" //Tipo do TSS mobile
	Local cXMLFile 		:= "" //arquivo XML
	Local cL2ItemAnt	:= ""
	Local nRet			:= 0
	Local aMensagem		:= ""
	Local cImpressora	:= LjGetStation("IMPFISC")
	Local cPorta		:= LjGetStation("PORTIF")
	Local lContinua		:= .F.
	Local cVersao		:= ""
	
	cMobNFCETSS			:= STFGetCfg("cMobNFCETSS", "0")
	lTSSDemoOff			:= IIF(ValType(cMobNFCETSS)="U", .F., cMobNFCETSS == "9")

	DEFAULT cXml 		:= ""
	DEFAULT cXmlProt	:= ""
	DEFAULT cChvNFCe	:= ""
	DEFAULT lDanfePad	:= .T.

//declaramos como PRIVATE, pois precisamos usar o TYPE para validar se determinadas tags existem nos objetos retornados pelo XMLParser
	Private oNFCe				//retorno do XML da NFCe funcao convertido para objeto
	Private oProt				//retorno do XML do protocolo de autorizacao convertido para objeto
	Private aDestNFCe	:= {}	//dados do destinatแrio
	Private aItemNFCe	:= {}	//dados dos itens

	BEGIN SEQUENCE

	//-----------------------------------------------------
	// Conversao XML da NFC-e e do Protocolo de Autorizacao
	//-----------------------------------------------------
		aRet := LjXMLNFCe(cXML)
		If aRet[1]
			oNFCe := aRet[2]
		Else
			BREAK
		EndIf
	
		aRet := LjXMLNFCe(cXMLProt)
		If aRet[1]
			oProt := aRet[2]
		Else
			BREAK
		EndIf
	
		/*
			Armazena a chave que estแ no arquivo XML, pois se o ERP enviar uma nota na modalidade NORMAL e o TSS ter entrado 
			em CONTINGENCIA de forma automatica, o elemento MODALIDADE da chave eletronica sera substituido pelo TSS	
		*/
		LjGrvLog(SL1->L1_NUM,"Chave eletronica da NFC-e - Antes",cChvNFCe)
		cChvNFCe := StrTran(oNFCe:_NFE:_INFNFE:_ID:TEXT, "NFe")	//Chave da NFC-e
		LjGrvLog(SL1->L1_NUM,"Chave eletronica da NFC-e - Depois",cChvNFCe)
		
		cVersao	:= AllTrim(oNFCe:_NFE:_INFNFE:_VERSAO:TEXT)

	//------------------------
	// Ponto de Entrada LJ7084
	//------------------------
	// Permite definir o que serแ realizado com os dados do DANFE
	// ex: customizar a impressao, e-mail, sms ou nao imprimir
	// .T. - apos a execucao do ponto de entrada, realiza a impressao padrao do DANFE
	// .F. - apos a execucao do ponto de entrada, NAO realiza a impressao padrao do DANFE
		If ExistBlock("LJ7084")
			lLj7084 := ExecBlock( "LJ7084", .F., .F., {oNFCe, oProt} )
			If ValType(lLj7084) <> "L"
				lLj7084 = .T.
			EndIf
		EndIf

	//--------------------------
	// Impressao padrao do DANFE
	//--------------------------
		If lDanfePad .AND. lLJ7084

		//----------------------------------------
		// Comunicacao com a impressora nao fiscal
		//----------------------------------------
			If !lPos .AND. nHdlECF == -1
				cImpressora	:= LJGetStation("IMPFISC")
				cPorta := "AUTO"

				If !IsBlind()
					LjMsgRun( "Aguarde. Abrindo a Impressora Nใo Fiscal...",, { || nHdlECF := INFAbrir( cImpressora,cPorta ) } )
				Else
					conout("Aguarde. Abrindo a Impressora...")
					nHdlECF := INFAbrir( cImpressora,cPorta )
				EndIf

				//Verifica se houve comunicacao com a impressora
				If nHdlECF == -1
					If !IsBlind()
						If ExistFunc("INFCon")	// LOJXECF.PRX
							// Se obrigar a impressao, verifica se a impressora estแ conectada
							lObrigaImp := LjObgCpVen(@aMensagem)

							If lObrigaImp
								
								lContinua := INFCon(.T.)	// Testa comunicacao com ECNF

								If !lContinua .And. Len(aMensagem) > 0
									Aviso( aMensagem[1], aMensagem[2], {aMensagem[3]} )
								EndIf
							EndIf
						EndIf
					Else
						conout("NFC-e: Nใo foi possํvel estabelecer comunica็ใo com a Impressora:" + cImpressora)
						//nao ha necessidade de retornar erro quando houver erro de impressora
					EndIf
					
					If !lContinua
						//aborta a impressao
						BREAK
					EndIf
				EndIf
			EndIf
		
		//Valida se existe nDecimais, variavel ้ Privete declarada no Loja701
			If Type("nDecimais") == "U"
				nDecimais := MsDecimais(1)				// Quantidade de casas decimais
			EndIf

			aFormas := LjDfRetFrm()

		//Verifica se conseguiu montar o objeto do XML e sinaliza nao contingencia 
			If Type("oProt:_PROTNFE:_INFPROT:_NPROT") == "O"
				cProtAuto 	:= AllTrim(oProt:_PROTNFE:_INFPROT:_NPROT:TEXT)
				lContigen	:= .F.

				If Type("oProt:_PROTNFE:_INFPROT:_DHRECBTO") == "O"
					cDtHoraAut := oProt:_PROTNFE:_INFPROT:_DHRECBTO:TEXT
					cProtAuto += " " + SubStr(cDtHoraAut,9,2) + "/" + SubStr(cDtHoraAut,6,2)  + "/" + SubStr(cDtHoraAut,1,4) 	//Data
					cProtAuto += " " + SubStr(cDtHoraAut,12,2) + ":" + SubStr(cDtHoraAut,15,2)  + ":" + SubStr(cDtHoraAut,18,2)  //Hora
				EndIf
			EndIf

		//------------------------------------------------------------
		//Separa objetos do XML para facilitar a manipulacao dos dados
		//------------------------------------------------------------
			aEmitNfce	:= oNfce:_NFE:_INFNFE:_EMIT 		//Emitente
		
		//Ambiente (Normal ou Homologa็ใo)
			cAmbiente := oNFCe:_NFE:_INFNFE:_IDE:_TPAMB:TEXT

		//Quando nใo informa CPF/CNPJ, nใo retorna o objeto _DEST
			If Type("oNfce:_NFE:_INFNFE:_DEST") == "O"
				aDestNfce	:= oNfce:_NFE:_INFNFE:_DEST 	//Destinatแrio
			EndIf
		
			aIdNfce		:= oNfce:_NFE:_INFNFE:_IDE			//Detalhe da NFC-e

			//Quando possui apenas um item, nใo retorna um Array de _PAG e sim os detalhes da Forma de Pagto, caso contrario retorna Array
			If cVersao >= "4.00"
				If Type("oNfce:_NFE:_INFNFE:_PAG:_DETPAG[1]") == "O"
					aPagNfce := oNfce:_NFE:_INFNFE:_PAG:_DETPAG
				Else
					aAdd(aPagNfce, oNfce:_NFE:_INFNFE:_PAG:_DETPAG)
				EndIf
			Else
				If Type("oNfce:_NFE:_INFNFE:_PAG[1]") == "O"
					aPagNfce := oNfce:_NFE:_INFNFE:_PAG
				Else
					aAdd(aPagNfce, oNfce:_NFE:_INFNFE:_PAG)
				EndIf
			EndIf

			//Quando possui apenas um item, nใo retorna um Array de _DET e sim os detalhes do produto, caso contrario retorna Array
			If Type("oNfce:_NFE:_INFNFE:_DET[1]") == "O"
				aItemNfce	:= oNfce:_NFE:_INFNFE:_DET
			Else
				aAdd( aItemNfce, oNfce:_NFE:_INFNFE:_DET )
			EndIf

			//Total da NF
			aTotal := oNfce:_NFE:_INFNFE:_TOTAL
		
			//Verifica compatibilidade de Impressao: 4-DANFE Detalhada e 5-DANFE Resumida
			If !aIdNfce:_TPIMP:TEXT $ "45"
				If !IsBlind()
					MsgStop(STR0014+aIdNfce:_TPIMP:TEXT)	//"Nfc-e: Tipo de Impressใo incompatํvel: "
				Else
					Conout(STR0014+aIdNfce:_TPIMP:TEXT)		//"Nfc-e: Tipo de Impressใo incompatํvel: "
				EndIf
			//aborta a rotina de impressao
				BREAK
			EndIf

		//
		// Divisใo I - Informa็๕es do Cabe็alho
		//
			If Type("aEmitNfce:_IM") == "O"
				cInscMun := " IM:"+aEmitNfce:_IM:TEXT
			EndIf
			cTexto += TAG_BMP_INI+TAG_BMP_FIM  //Logo da NFC-e, deve estar carregado na impressora(Utilizar Tool para carregar imagem)
			cTexto += cTagCondIni + AllTrim(aEmitNfce:_XNOME:TEXT) + cCrLf 						//Denomina็ใo do Emitente
			cTexto += AllTrim("CNPJ:" + aEmitNfce:_CNPJ:TEXT + " / IE:" + aEmitNfce:_IE:TEXT + cInscMun) + cCrLf	//CNPJ do Emitente //Inscri็ใo Estadual do Emitente
			cTexto += AllTrim(aEmitNfce:_ENDEREMIT:_XLGR:TEXT) + ;
				" Nr." + AllTrim(aEmitNfce:_ENDEREMIT:_NRO:TEXT) + "," + ;
				AllTrim(aEmitNfce:_ENDEREMIT:_XBAIRRO:TEXT) + "," + ;
				AllTrim(aEmitNfce:_ENDEREMIT:_XMUN:TEXT) + ", " + ;
				AllTrim(aEmitNfce:_ENDEREMIT:_UF:TEXT) + cTagCondFim + cCrLf		//Endere็o do Emitente
			cTexto += cLinha

		//
		// Divisใo II – Informa็๕es Fixas do DANFE NFC-e
		//		
			cTexto += TAG_CENTER_INI+cTagCondIni+"DANFE NFC-e - Documento Auxiliar" + cTagCondFim+TAG_CENTER_FIM + cCrLf
			cTexto += TAG_CENTER_INI+cTagCondIni+"da Nota Fiscal Eletr๔nica para Consumidor Final" + cTagCondFim+TAG_CENTER_FIM+ cCrLf
			
			//Mensagem nao deve ser apresentada para o Estado PR
			If !LjAnalisaLeg(78)[1]
			     cTexto += TAG_CENTER_INI+cTagCondIni+"Nใo permite aproveitamento de cr้dito de ICMS" + cTagCondFim+TAG_CENTER_FIM + cCrLf
			EndIf
			
			cTexto += cLinha

		//
		// Divisใo III – Informa็๕es de Detalhe da Venda
		// * a impressao dessa divisใo ้ opcional ou conforme definido por UF
		// 
			cTexto += cTagCondIni+TAG_NEGRITO_INI+"Codigo          Descricao       Qtd Un   VlUnit.  VlTotal"+TAG_NEGRITO_FIM+cTagCondFim+ cCrLf

			For nX := 1 to Len(aItemNfce)

				nContItImp++ //Contador de itens a serem impressos

				nItemQtde	:= Val(aItemNfce[nX]:_PROD:_QCOM:TEXT)
				nItemUnit 	:= Val(aItemNfce[nX]:_PROD:_VUNCOM:TEXT)
				nItemTotal	:= Val(aItemNfce[nX]:_PROD:_VPROD:TEXT)

			//Quando desconto, subtrai do valor do item
				If Type("aItemNfce["+AllTrim(Str(nX))+"]:_PROD:_VDESC") == "O"
					nTotDesc += Val(aItemNfce[nX]:_PROD:_VDESC:TEXT)
				EndIf

			//Acumulamos o acrescimo (Frete/Seguro/Despesa)
				If Type("aItemNfce["+AllTrim(Str(nX))+"]:_PROD:_VOUTRO") == "O"
					nTotAcresc += Val(aItemNfce[nX]:_PROD:_VOUTRO:TEXT)
				EndIf

				cTexto += TAG_CONDEN_INI
				cTexto += PADR(aItemNfce[nX]:_PROD:_CPROD:TEXT,15)		+ " "	//Codigo de Produto
			
			//Se a Descricao for maior que 12 caracteres, imprimimos a descricao em uma linha soh e os outros 
			// campos na linha seguinte, caso contrario, todas as informacoes sao impressas em uma linha unica
				If Len(aItemNfce[nX]:_PROD:_XPROD:TEXT) > 13
					cTexto += PADR(aItemNfce[nX]:_PROD:_XPROD:TEXT,40)	+ " "	//Descricao de Produto
					cTexto += Space(28)
				Else
					cTexto += PADR(aItemNfce[nX]:_PROD:_XPROD:TEXT,12)	+ " "	//Descricao de Produto
				EndIf
			
				cTexto += PADL(AllTrim(Str(nItemQtde)),6) 				+ " "					//Qtde
				cTexto += PADR(aItemNfce[nX]:_PROD:_UCOM:TEXT,2)		+ " "					//Unidade de Medida
				cTexto += PadL(AllTrim(Str(nItemUnit ,(21-nDecVRUNIT), nDecVRUNIT)),8)	+ " "	//Valor Unit.
				cTexto += PADL(AllTrim(Str(nItemTotal,18, 2)),8) 			  				+ "  "	//Valor Total
			
				If nMVNFCEDES == 1
					If Type("aItemNfce["+AllTrim(Str(nX))+"]:_PROD:_VDESC") == "O"
						cTexto += PADR("Desconto no Item " + aItemNfce[nX]:_PROD:_CPROD:TEXT, 29)
						cTexto += PADL("-" + AllTrim(Str(Val(aItemNfce[nX]:_PROD:_VDESC:TEXT),18, 2)),26)
					EndIf
				EndIf
			
				cTexto += TAG_CONDEN_FIM + cCRLF

			//Tratamento necessแrio pois dependendo tamanho das informa็๕es dos itens a serem impressos,
			//apos um determinado tamanho o texto nใo ้ impresso, gerenado o erro de DEBUG/TOTVSAPI na DLL.
			//para isso foi quebrada a impressใo em 50 itens.
				If nContItImp == 30  .AND. !lTSSDemoOff
					If !lPos
						INFTexto(cTexto)  //Envia comando para a Impressora
					Else
						STWPrintTextNotFiscal(cTexto)
					EndIf
					cTexto := ""
					nContItImp := 0
				EndIf

			Next nX
			cTexto += cLinha
			
		//
		// Divisใo IV – Informa็๕es de Total do DANFE NFC-e
		//
			cTexto += cTagCondIni+"Qtd. Total de Itens"+cTagCondFim + cTagCondIni + PADL( AllTrim( Str(Len(aItemNfce)) ),37 ) + cTagCondFim + cCrLf
			cTexto += cTagCondIni+"Valor Total R$"+cTagCondFim + cTagCondIni + PADL(AllTrim(Str(Val(aTotal:_ICMSTOT:_VNF:TEXT),18,2)),42) + cTagCondFim + cCrLf
		
			If nTotDesc > 0
				cTexto += cTagCondIni + "Valor Descontos R$" + cTagCondFim + cTagCondIni + PADL(AllTrim(Str(nTotDesc,18,2)),39) + cTagCondFim + cCrLf
			EndIf
		
			If nTotAcresc > 0
				cTexto += cTagCondIni + "Valor Acrescimos R$" + cTagCondFim + cTagCondIni + PADL(AllTrim(Str(nTotAcresc,18,2)),39) + cTagCondFim + cCrLf
			EndIf
		
			cTexto += TAG_NORMAL_INI+TAG_NEGRITO_INI+"Forma de Pagamento                    Valor Pago"+TAG_NEGRITO_FIM+TAG_NORMAL_FIM + cCrLf
		
			For nX := 1 to Len(aPagNFCe)
							
				If (nY := aScan(aFormas,{|x| Alltrim(x[2]) == Alltrim(aPagNfce[nX]:_TPAG:TEXT) })) > 0
					cTexto += cTagCondIni+aFormas[nY][1] +;
						PADL( AllTrim(Str(Val(aPagNfce[nX]:_VPAG:TEXT),18,2)),39 )+ cTagCondFim + cCrLf
				Else
					cTexto += cTagCondIni + "OUTROS" +;
						PadL( AllTrim(Str(Val(aPagNfce[nX]:_VPAG:TEXT),18,2)),39 )+ cTagCondFim + cCrLf
				EndIf
			
			Next nX

		//
		// Divisใo V – Informa็๕es dos Tributos no DANFE NFC-e
		//
			If lL2TotImp .AND. ExistFunc("Lj950ImpNC")
		
			//Totaliza Imposto
				DbSelectArea("SL2")
				SL2->(DbSeek(xFilial("SL2")+SL1->L1_NUM))
				cL2ItemAnt := ""

				While SL2->( !Eof() ) .AND. ( xFilial("SL2") + SL1->L1_NUM == SL2->L2_FILIAL + SL2->L2_NUM )
					If RTrim(cL2ItemAnt) <> RTrim(SL2->L2_ITEM)
						nTotImpNCM += SL2->L2_TOTIMP
						nTotVLRNCM += SL2->L2_VLRITEM
					EndIf
				
					cL2ItemAnt := SL2->L2_ITEM
					SL2->( dbSkip() )
				End

				cTexto += cLinha
				cTexto += TAG_CONDEN_INI + Lj950ImpNC(nTotVLRNCM,nTotImpNCM,nDecimais, .T.) + TAG_CONDEN_FIM + cCrLf
		
			EndIf
			cTexto += cLinha
			
		//
		//Divisใo Va – Mensagem de Interesse do Contribuinte
		//Conte๚do da tag <infCpl> - Informa็๕es Complementares
		//
			If Type("oNfce:_NFE:_INFNFE:_INFADIC") == "O"
				cTexto += TAG_CENTER_INI + TAG_NEGRITO_INI

			//para que haja a quebra de linha durante a impressao, separamos cada linha por |
				aInfCpl := StrToKArr(oNfce:_NFE:_INFNFE:_INFADIC:_INFCPL:TEXT, "|")
				nInfCpl := Len( aInfCpl )	//quantidade de quebra de linhas
				For nY := 1 to nInfCpl
					cTexto += aInfCpl[nY]
					If nY <> nInfCpl
						cTexto += cCrLf
					EndIf
				Next

				cTexto += TAG_NEGRITO_FIM + TAG_CENTER_FIM + cCrLf
			EndIf
			cTexto += cLinha

		//
		// Divisใo VI – Mensagem Fiscal e Informa็๕es da Consulta via Chave de Acesso
		//
			If cAmbiente == "2"
				cTexto += TAG_CENTER_INI+ TAG_NEGRITO_INI +"EMITIDA EM AMBIENTE DE TESTE - SEM VALOR FISCAL" + TAG_NEGRITO_FIM + TAG_CENTER_FIM + cCrLf
			EndIf

			If lContigen
				cTexto += TAG_CENTER_INI+ TAG_NEGRITO_INI +"NFC-e EMITIDA EM CONTINGสNCIA" + TAG_NEGRITO_FIM + TAG_CENTER_FIM + cCrLf
			EndIf

			cTexto += cTagCondIni
			cTexto += "Numero:" + aIdNfce:_NNF:TEXT 								//N๚mero da NFC-e
			cTexto += " Serie:" + aIdNfce:_SERIE:TEXT 								//S้rie da NFC-e
			cTexto += " Emissao:"
			cTexto += " " + SubStr(aIdNfce:_DHEMI:TEXT,9,2) + "/" + SubStr(aIdNfce:_DHEMI:TEXT,6,2)  + "/" + SubStr(aIdNfce:_DHEMI:TEXT,1,4) 	//Data
			cTexto += " " + SubStr(aIdNfce:_DHEMI:TEXT,12,2) + ":" + SubStr(aIdNfce:_DHEMI:TEXT,15,2)  + ":" + SubStr(aIdNfce:_DHEMI:TEXT,18,2)  //Hora
		//TODO: Quando conting๊ncia, deve emitir uma via para o estabelecimento
			cTexto += cTagCondFim + cCrLf
		
			cTexto += TAG_CENTER_INI+cTagCondIni+"Via Consumidor"+cTagCondFim+ TAG_CENTER_FIM + cCrLf
		
			cTexto += cLinha
			cTexto += TAG_CENTER_INI+cTagCondIni+" Consulte pela chave de acesso em: " + cTagCondFim+TAG_CENTER_FIM + cCrLf
		
			cTexto += TAG_CENTER_INI+cTagCondIni+ LjNFCeURL(cAmbiente, .T.) + cTagCondFim+TAG_CENTER_FIM + cCrLf
		
			cTexto += TAG_CENTER_INI+ "Chave de Acesso" + TAG_CENTER_FIM + cCrLf	//A frase “CHAVE DE ACESSO”, em caixa alta;

				cTexto += TAG_CENTER_INI+cTagCondIni
			cTexto += SubStr(cChvNFCe, 1,4) + " "
			cTexto += SubStr(cChvNFCe, 5,4) + " "
			cTexto += SubStr(cChvNFCe, 9,4) + " "
			cTexto += SubStr(cChvNFCe,13,4) + " "
			cTexto += SubStr(cChvNFCe,17,4) + " "
			cTexto += SubStr(cChvNFCe,21,4) + " "
			cTexto += SubStr(cChvNFCe,25,4) + " "
			cTexto += SubStr(cChvNFCe,29,4) + " "
			cTexto += SubStr(cChvNFCe,33,4) + " "
			cTexto += SubStr(cChvNFCe,37,4) + " "
			cTexto += SubStr(cChvNFCe,41,4)
			cTexto += cTagCondFim+TAG_CENTER_FIM	+ cCrLf
			cTexto += cLinha

		//
		// Divisใo VII – Informa็๕es sobre o Consumidor
		//
			cTexto += TAG_CENTER_INI+"Consumidor"+TAG_CENTER_FIM+ cCrLf
			cTexto += TAG_CENTER_INI+cTagCondIni
			If Empty(aDestNfce)
				cTexto += "Consumidor nao identificado" + cCrLf //Deve constar a palavra "CONSUMIDOR" centralizada e em caixa alta
			Else
				If Type("aDestNfce:_CNPJ") <> 'U'
					cTexto += "CNPJ:" + AllTrim(aDestNfce:_CNPJ:TEXT)
				ElseIf Type("aDestNfce:_CPF") <> 'U'
					cTexto += "CPF:" + AllTrim(aDestNfce:_CPF:TEXT)
				ElseIf Type("aDestNfce:_IDESTRANGEIRO") <> 'U'
					cTexto += "Id. Estrangeiro:" + AllTrim(aDestNfce:_IDESTRANGEIRO:TEXT)
				EndIf
			
				If Type("aDestNfce:_XNOME") <> 'U'
					cTexto += " Nome:" + AllTrim(aDestNfce:_XNOME:TEXT) + ' '
				EndIf

			//Verifica se possui endere็o			
				If Type("aDestNfce:_ENDERDEST") <> 'U'
					cTexto += " Endereco:" + AllTrim(aDestNfce:_ENDERDEST:_XLGR:TEXT) + ',' + AllTrim(aDestNfce:_ENDERDEST:_NRO:TEXT) + ' ' + AllTrim(aDestNfce:_ENDERDEST:_XBAIRRO:TEXT) + ' ' + aDestNfce:_ENDERDEST:_XMUN:TEXT + ' '
				EndIf

				cTexto += cCrLf
			EndIf
			cTexto += cTagCondFim+TAG_CENTER_FIM
			cTexto += cLinha

		//
		// Divisใo VIII – Informa็๕es da Consulta via QR Code
		//
			cKeyQRCode := LjNFCeQRCo(oNFCe, cAmbiente)	//Obtem o QR-Code

			cTexto += TAG_CENTER_INI+cTagCondIni+"Consulta via leitor de QR Code"+cTagCondFim+TAG_CENTER_FIM + cCrLf
			cTexto += TAG_CENTER_INI+TAG_QRCODE_INI+cKeyQRCode+TAG_QRCODE_FIM+TAG_CENTER_FIM
			If !lContigen
				cTextoTemp := "ProtocoloAutorizacao:" + cProtAuto
				cTexto += cTagCondIni+ cTextoTemp + cTagCondFim + cCrLf
			EndIf
			cTexto += cLinha

		//Salta linha extra
			For nX := 1 to nSaltoLn
				cTexto += cCrLf
			Next nX

			If !lTSSDemoOff
			//----------------
			// Imprime o DANFE
			//----------------
				If SuperGetMV("MV_LJSTPRT",,1) == 2 .And. ExistBlock("LOJRNFCe") // Impressora Laser
					U_LOJRNFCe(	oNFCe		, oProt		, nDecimais	, aFormas	,;
						cProtAuto	, lContigen	, cDtHoraAut, aEmitNfce	,;
						aDestNfce	, aIdNfce	, aPagNfce	, aItemNfce	,;
						aTotal		, cChvNFCe	, cInscMun	)
				Else //Imprime Nใo Fiscal
					If lPos
						STWPrintTextNotFiscal(cTexto)
					Else
						LjGrvLog(SL1->L1_NUM,"Envia comando para a Impressora - Impressao da Danfinha",cTexto)
						nRet := INFTexto(cTexto)	//Envia comando para a Impressora
						LjGrvLog(SL1->L1_NUM,"Retorno da Impressao da Danfinha",nRet)
					EndIf
				EndIf
	
			//
			//Realiza o corte do papel, apos a impressao da DANFE
			//
				If lGuil
					cTexto := TAG_GUIL_INI+TAG_GUIL_FIM		//Corte de Papel
	
					If lPos
						STWPrintTextNotFiscal(cTexto)
					Else
						nRet := INFTexto(cTexto)	 //Envia comando para a Impressora
						LjGrvLog(SL1->L1_NUM,"Retorno do envio do comando de guilhotina para a impressora",nRet)
					EndIf
				EndIf
			Else
				cXML := StrTran(cXML, '<?xml version="1.0" encoding="UTF-8"?>', '')
			
				cXMLFile := cXML
				STWNFCeImp(cXMLFile, "OFFLINE", cKeyQrCode, 48, 1)

			EndIf
	
		EndIf

	RECOVER
		lRet := .F.

	END SEQUENCE

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLjNfceQrCo บAutor ณVendas Cliente      บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera link para consulta da NFC-e via QrCode			      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpC1 - Link/Chave formatada						 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LjNfceQrCo( oNFCe, cAmbiente )

	Local cChNFe 		:= "chNFe="							//oNfce:_NFE:_INFNFE:_ID:TEXT
	Local cnVersao		:= "&nVersao=" 						//Versao do QrCode
	Local cTpAmb		:= "&tpAmb=" 						//oNfce:_NFE:_INFNFE:_IDE:_TPAMB:TEXT
	Local cDest			:= ""								//oNfce:_NFE:_INFNFE:_DEST Documento de Identifica็ใo do Consumidor
	Local cDhEmi		:= "&dhEmi="						//oNfce:_NFE:_INFNFE:_IDE:_DHEMI:TEXT
	Local cvNF          := "&vNF="	   						//oNfce:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VNF:TEXT
	Local cvICMS        := "&vICMS="						//oNfce:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VICMS:TEXT
	Local cDigVal       := "&digVal="						//oNfce:_NFE:_SIGNATURE:_SIGNEDINFO:_REFERENCE:_DIGESTVALUE:TEXT
	Local cIdToken      := "&cIdToken="						//Nใo definido qual serแ o padrใo
	Local cHashQrCode   := "&cHashQRCode="					//Hash da concatenacao dos campos
	Local cKeyQrCode	:= ""								//QrCode Formatado com URL
	Local cToken		:= SuperGetMv( "MV_NFCETOK",, "" )	//Token fornecido ao cliente(por CNPJ) pelo Sefaz (32 posicoes), quando ambiente de homologacao o Token e formado com base no Cnpj
	Local lTSSDemoOff := .F.//Parametro TSS demo (off-line)
	Local cMobNFCETSS := "0" //Tipo do TSS mobile

	Default oNFCe		:= Nil
	Default cAmbiente	:= ""
 
	PRIVATE aDestNfce	:= {}

	cMobNFCETSS			:= STFGetCfg("cMobNFCETSS", "0")
	lTSSDemoOff := IIF(ValType(cMobNFCETSS)="U", .F., cMobNFCETSS == "9")

	If Type("oNfce:_NFE:_INFNFE:_DEST") == "O"
		aDestNfce	:= oNfce:_NFE:_INFNFE:_DEST 		//Destinatแrio
	
		If Empty(aDestNfce)
			cDest := ""
		ElseIf Type("aDestNfce:_CNPJ") <> 'U'
			cDest := "&cDest=" + AllTrim(aDestNfce:_CNPJ:TEXT)
		ElseIf Type("aDestNfce:_CPF") <> 'U'
			cDest := "&cDest=" + AllTrim(aDestNfce:_CPF:TEXT)
		EndIf
	EndIf

	cChNFe 		+= SubStr(oNfce:_NFE:_INFNFE:_ID:TEXT,4,Len(oNfce:_NFE:_INFNFE:_ID:TEXT))
	cnVersao	+= "100" 	//Somente homologado na versao 100, se homologar outras versoes de QrCode sera necessario criar aram
	cTpAmb		+= cAmbiente
	cDhEmi		+= LjAsc2Hex(oNfce:_NFE:_INFNFE:_IDE:_DHEMI:TEXT)
	cvNF        += oNfce:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VNF:TEXT
	cvICMS      += oNfce:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VICMS:TEXT
	If !lTSSDemoOff
		cDigVal     += LjAsc2Hex(oNfce:_NFE:_SIGNATURE:_SIGNEDINFO:_REFERENCE:_DIGESTVALUE:TEXT)
	Else
		cDigVal     += LjAsc2Hex("5ea2fab8521fdb16eadd13ee59aac501")// Demo de TSS NFCE
	EndIf
	cIdToken    += SuperGetMv("MV_NFCEIDT" ,,"000001") //ID do token (CSC) disponibilizado pelo SEFAZ

//Concatena todas as informacoes e extrai Hash(SHA1)
	cHashQRCode += Upper( SHA1(cChNFe+cnVersao+cTpAmb+cDest+cDhEmi+cvNF+cvICMS+cDigVal+cIdToken+cToken) )

//Verifica (cEstCob) para qual Sefaz/URL deve apontar o QrCode 
	cKeyQRCode	:= LjNFCeURL(cAmbiente)

	cKeyQrCode	+= cChNFe
	cKeyQrCode	+= cnVersao
	cKeyQrCode	+= cTpAmb
	cKeyQrCode	+= cDest
	cKeyQrCode	+= cDhEmi
	cKeyQrCode	+= cvNF
	cKeyQrCode	+= cvICMS
	cKeyQrCode	+= cDigVal
	cKeyQrCode	+= cIdToken
	cKeyQrCode	+= cHashQRCode

	conout("QRCode: " + cKeyQRCode)

Return cKeyQrCode


//--------------------------
/*/{Protheus.doc} LjNFCeCanc
Realiza o pedido de cancelamento/inutiliza็ใo da NFC-e ao TSS.
O cancelamento/inutiliza็ใo ้ realizado de forma assํncrona
@param   cSerie	S้rie da nota fiscal
@param   cDoc	N๚mero da nota fiscal
@param   lNFCeTSS NFCe Transmitida por TSS
@author  Varejo
@version P11
@since   20/10/2014
@return  lRet	Indica se a nota foi enviada ao TSS
/*/
Function LjNFCeCanc( cSerie, cDoc, lNFCeTSS )

	Local cXML 		:= ""
	Local cIDEnt	:= ""	//ID da entidade onde se deseja realizar o cancelamento
	Local cCNPJ		:= ""   //CNPJ da empresa
	Local cUFEnt	:= ""	//Estado de Cobran็a ou Entrega
	Local cURL		:= SuperGetMV("MV_NFCEURL",,"")
	Local nDoc		:= 0	//numero da nota no formato [N]
	Local nTamF2DOC := TamSX3("F2_DOC")[1]
	Local lRet		:= .F.	//indica se a nota foi enviada ao TSS
	Local lLojxFunb	:= ExistFunc("LjDataConv")	//indica se o LOJXFUNB cont้m as fun็๕es necessแrias
	Local cErro		:= ""
	Local cMvModNFCe:= ""	//Modalidade retornada do servidor TSS	
	Local aGetMvTSS := {}	//[1] executado com suceso [2] conteudo do parametro
	Local oWs 		:= Nil


	Default cSerie	:= ""
	Default cDoc	:= ""
	Default lNFCeTSS := .T.
	If lNFCeTSS
		If lLojxFunb
	
		//nota no formato [N]um้rico
			nDoc := Val( cDoc )
		
		//obtemos o ID da Entidade
			cIDEnt :=  LjTSSIDENT("65")
		
		//Obtemos a e MODALIDADE do TSS
			aGetMvTSS := LjGetMVTSS("MV_MODNFCE","1")
			If aGetMvTSS[1]
				cMvModNFCe := SubStr( aGetMvTSS[2], 1, 1 )
				If cMvModNFCe == "2"
					cMvModNFCe := "9"
				EndIf
			EndIf
		
		//Se obteve as configura็๕es do TSS, prossegue com a opera็ใo
			If !Empty(cMvModNFCe)
		
			//tratamento para CNPJF e Estado de Entrega/Cobran็a
				cUFEnt	:= IIF( !lEndFis, SM0->M0_ESTCOB, SM0->M0_ESTENT )
				cCNPJ	:= SM0->M0_CGC
	
			//---
			// instanciamos o WSNFeSBRA
			//---
				oWs	:= WSNFeSBRA():New()
				oWs:cUserToken 		:= "TOTVS"
				oWs:cID_ENT    		:= cIDEnt
				oWS:_URL       		:= AllTrim(cURL)+"/NFeSBRA.apw"
				oWs:oWsNFe:oWsNotas	:= NFESBRA_ARRAYOFNFES():New()
		
			//alimenta o atributo oWsNFe:oWsNotas:oWSNFES com uma instancia do NFESBRA_NFES
				Aadd( oWs:oWsNFe:oWsNotas:oWSNFES, NFESBRA_NFES():New() )
		
			//alimenta o atributo cID
				Atail(oWs:oWsNFe:oWsNotas:oWSNFES):cID := cSerie + cDoc
		
				cXML := LjCodIBGE(cUFEnt) 					+ ;	// Codigo IBGE
				LjDataConv(DDATABASE,"YYMM") 		+ ;	// AAMM
				cCNPJ 								+ ; // CNPJ
				"65" 								+ ;	// Modelo
				StrZero( Val(cSerie),3 ) 			+ ; // Serie
				StrZero( nDoc,9 ) 					+ ;	// Doc
				cMvModNFCe				 			+ ;	// Modalidade
				LjNumDecre( StrZero(Val(SubStr(StrZero(nDoc,nTamF2DOC),2,8)),8) ) //Doc na forma descrescente (8 digitos)
	
			//alimenta o atributo XML
	
				Atail(oWs:oWsNFe:oWsNotas:oWSNFES):cXML := 'Id="' + cXML + Modulo11(cXML) + '"'
		
			//execu็ใo do m้todo CancelaNotas
				lRet := oWs:CancelaNotas()
				If ValType(lRet) == "U" .OR. !lRet
					lRet := .F.
				
					If !Empty( GetWscError(3) )
						cErro := GetWscError(3)	//SOAP Fault Description
					Else
						cErro := GetWscError(1)	//Resumo do Erro
					EndIf
				Else
					If ValType(oWs:OWSCANCELANOTASRESULT:OWSID:CSTRING[1]) == "C"
						If oWs:OWSCANCELANOTASRESULT:OWSID:CSTRING[1] <> ( cSerie + cDoc )
							lRet := .F.
							cErro := STR0024 + (cSerie + cDoc) + " <> " + oWs:OWSCANCELANOTASRESULT:OWSID:CSTRING[1]
						//"ID enviado e diferente do ID retornado: "				
						EndIf
					Else
						lRet := .F.
						cErro := STR0025	//"ID nao retornado pelo TSS"
					EndIf
	
				EndIf
			EndIf
		Else
			cErro := STR0026 + "LOJXFUNB.PRW"	//"Por favor, atualize o fonte: "
		EndIf

	Else
	//Transmissใo Lib Perif้rico
		lRet := LjDNFCeCanc(cSerie, cDoc, lNFCeTSS)
	EndIf

//Mensagem de erro
	If !lRet
		If !IsBlind()
			Alert( cErro )
		EndIf
		LjGrvLog( SL1->L1_NUM, cErro )
	EndIf
	
	//Destroi o objeto para desalocar memoria
	If oWs <> Nil
		FreeObj(oWs)
		oWs := Nil
	EndIf
	
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  LjNfceImp   บAutor ณVendas Cliente      บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Reimpressao da Danfe 									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1 - Se impressao foi realizada				 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LjNFCeImp( cL1Fil, cL1Num )

	Local cXml 		:= ""
	Local cXmlProt	:= ""
	Local lRet			:= .F.
	Local lPosiciona	:= .T.	//Sinaliza quando SL1 posicionado em registro diferente da Venda Atual, evitando Seek quando ja posicionado (houve situacao em ambiente de cliente onde o Seek falha quando ja posicionado)
	Local aRetAux		:= ""
	Local cChvNFCe	:= ""

	DEFAULT cL1Fil		:= ""
	DEFAULT cL1Num		:= ""
           
//Posiciona cabecalho da venda, demais tabelas(L2,L4) sao posicionadas na geracao do XML
	If ( (SL1->L1_FILIAL + SL1->L1_NUM) <> ( cL1Fil+cL1Num ) )
		lPosiciona := .F.
		DbSelectArea("SL1")
		SL1->( DbSetOrder(1) )     // L1_FILIAL + L1_NUM
	EndIf

	If lPosiciona .OR. SL1->( DbSeek(cL1Fil+cL1Num) )
		cChvNFCe := SL1->L1_KEYNFCE

	//Recupera XML da Nota
		lRet := IIF( LjNFCeGet( @cXml, @cXmlProt ),.T.,.F. )

		If lRet .And. ExistFunc("U_LjRDnfNfce") //Tivemos problema devido ao IXBLOG, portanto chame como U_XXX
			aRetAux := U_LjRDnfNfce( cXML, cXMLProt, cChvNFCe, .T. )
			If Len(aRetAux) > 0
				If ValType(aRetAux[1]) <> "L"
					aRetAux[1] = .T.
				EndIf
				lRet := aRetAux[1]
			Else
				lRet := .F.
			EndIf
		ElseIf lRet
		//Imprime a DANFE PADRAO
			LjNFCeDANFE( cXml, cXmlProt, Nil, .T. )
		EndIf
	EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  LjNfceGet   บAutor ณVendas Cliente      บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Recupera XML da NFCe via conexao com TSS					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1 - Se impressao foi realizada				 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LjNfceGet( cXml, cXmlProt, cDoc, cSerie, lMsgAlert, nTpXmlRet )

	Local	cID			:= ""		//ID para facilitar localiza็ใo da nota no TSS
	Local	cChaveNfce	:= ""
	Local	lRet		:= .F.
	Local 	cIdEnt		:= ""		//(Tabela:SPED001 do TSS)
	Local	cURL		:= ""
	Local	lEnvia		:= .T.
	Local 	nRegSL1 	:= 0

	PRIVATE	oWS		 	:= nil
	
	Default cDoc		:= ""
	Default cSerie		:= ""
	Default lMsgAlert 	:= .T.
	Default nTpXmlRet	:= 1 //Tipo de Protocolo de retorno que deve alimentar no parametro de referencia (cXmlProt)  (1=Protocolo NFe;  2=Protocolo NFe cancelada)

	If Empty(cDoc) .And. Empty(cSerie)
		nRegSL1 := SL1->(Recno())
		
		//SL1 deve estar posicionada        
		SL1->(dbGoTo(nRegSL1))
	      
		cID			:= SL1->L1_SERIE + SL1->L1_DOC
		cChaveNfce	:= AllTrim(SL1->L1_KEYNFCE)
	Else
		cID	:= cSerie + cDoc
	EndIf

	cIDEnt := LjTSSIDENT("65")

	If !Empty(cIDEnt)
	
		While lEnvia

			lEnvia	:= .F.
			cURL   	:= PadR(GetNewPar("MV_NFCEURL","http://"),250)
		
			oWS													:= WSNFESBRA():new()
			oWS:_URL											:= AllTrim(cURL)+"/NFESBRA.apw"
			oWS:cUSERTOKEN										:= "TOTVS"
			oWS:cID_ENT											:= cIdEnt
			oWS:nDIASPARAEXCLUSAO := 0
                                     
			oWS:oWSNFEID 										:= NFESBRA_NFES2():New()
			oWS:oWSNFEID:oWSNotas	 							:= NFESBRA_ARRAYOFNFESID2():New()
			aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
			Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID 		:= cId
		
			lRet := oWS:RETORNANOTAS()
		
			If lRet == Nil .OR. !lRet
				lRet := .F.
				If lMsgAlert
					If !IsBlind()
						lEnvia := IIF(Aviso(STR0022,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{STR0017,STR0018},3,STR0016)==1,.T.,.F.)			//"NFC-e: Nใo foi possํvel recuperar XML(Conexใo TSS)" ##//"SIM" //NรO ## //
					Else
						Conout(STR0022,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))) //"NFC-e: Nใo foi possํvel recuperar XML(Conexใo TSS)"
					EndIf
				EndIf
			EndIf
		EndDo
		
	//Atualiza XML, impressใo deve ser realizada com base no XML de Retorno do TSS
		If lRet .And. Len(oWS:OWSRETORNANOTASRESULT:OWSNOTAS:OWSNFES3) > 0
			If nTpXmlRet == 1
				cXML 		:= oWS:OWSRETORNANOTASRESULT:OWSNOTAS:OWSNFES3[1]:OWSNFE:CXML
				cXMLProt	:= oWS:OWSRETORNANOTASRESULT:OWSNOTAS:OWSNFES3[1]:OWSNFE:CXMLPROT
			Else
				If oWS:OWSRETORNANOTASRESULT:OWSNOTAS:OWSNFES3[1]:OWSNFECANCELADA <> Nil
					cXML 		:= oWS:OWSRETORNANOTASRESULT:OWSNOTAS:OWSNFES3[1]:OWSNFECANCELADA:CXML
					cXMLProt	:= oWS:OWSRETORNANOTASRESULT:OWSNOTAS:OWSNFES3[1]:OWSNFECANCELADA:CXMLPROT
				EndIf
			EndIf
		Else
			lRet := .F.
			If lMsgAlert
				If !IsBlind()
					ApMsgInfo(STR0022,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))) //"NFC-e: Nใo foi possํvel recuperar XML(Conexใo TSS)"
				Else
					Conout(STR0022,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))) //"NFC-e: Nใo foi possํvel recuperar XML(Conexใo TSS)"
				EndIf		
			EndIf
		EndIf
	EndIf
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  LjconvType  บAutor ณVendas Cliente      บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Converte Tipo Numerico/Data/String para padrao esperado no บฑฑ
ฑฑบ			   XML														  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpC1 - String com parte do XML							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjconvType( xValor, nTam, nDec )

	Local cNovo		:= ""
	Local lLojxFunB	:= ExistFunc("LjDataConv")

	DEFAULT	nDec	:= 0

	do case
	case valType( xValor ) == "N"
		cNovo	:= allTrim( str( xValor, nTam, nDec ) )
	case valType( xValor ) == "D"
		If lLojxFunB
			cNovo := LjDataConv( xValor, "YYYYMMDD" )
		Else
			cNovo := FsDateConv( xValor, "YYYYMMDD" )
		EndIf
		cNovo	:= subStr( cNovo, 1, 4 ) + "-" + subStr( cNovo, 5, 2 ) + "-" + subStr( cNovo, 7 )
	case valType( xValor ) == "C"
		if nTam == nil
			xValor	:= allTrim( xValor )
		endif
		default	nTam	:= 60
		cNovo	:= allTrim( enCodeUtf8( noAcento( subStr( xValor, 1, nTam ) ) ) )
	endcase

return cNovo


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  LjNfceUrl   บAutor ณVendas Cliente      บ Data ณ  24/06/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna URL para consulta, conforme definido no Manual de  บฑฑ
ฑฑบ			   Padroes Tecnicos do DANFE-NFC-e e QR Code versao 3.1		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpC1 - String com URL para consulta da Danfe				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LjNFCeURL(cMvAmbNFCe, lURLChave)

	Local cURL 	  	:= "URL de consulta nใo Definida"
	Local cEstCob 	:= AllTrim( IIf(!lEndFis, SM0->M0_ESTCOB, SM0->M0_ESTENT) ) //Estado de cobranca do SIGAMAT.EMP porque e o estado onde o cliente Microsiga sera tributado, para validar qual endereco do Sefaz o Link deve apontar
	Local cMvVerNFCe	:= ""
	Local aGetMvTSS 	:= {}
	
	Default cMvAmbNFCe	:= ""
	Default lURLChave	:= .F. 	//Se URL de Consulta por Digitacao da Chave

	//Obtemos a versao da NFC-e do TSS
	aGetMvTSS := LjGetMVTSS("MV_VERNFCE")
	If aGetMvTSS[1]
		cMvVerNFCe := AllTrim( aGetMvTSS[2] )
		
		//Atualiza parโmetro MV_VERNFCE para manter legado, apesar de considerar sempre a versใo do TSS		
		If AllTrim(cMvVerNFCe) <> AllTrim(SuperGetMv("MV_VERNFCE",, "4.00")) 
			PutMv("MV_VERNFCE" , cMvVerNFCe)
		EndIf
	EndIf

//URLs para Ambiente de Producao                
	If cMvAmbNFCe == "1"
	
		If cEstCob == "AC"
			cUrl := IIF(lUrlChave,"www.sefaznet.ac.gov.br/nfce","http://www.sefaznet.ac.gov.br/nfce/qrcode?") //URL definida no Documento do Projeto "www.sefaznet.ac.gov.br/nfe/NFe.jsp?opc=3"
		ElseIf 	cEstCob == "AM"
			cUrl := IIf(lURLChave, "http://sistemas.sefaz.am.gov.br/nfceweb/formConsulta.do", "http://sistemas.sefaz.am.gov.br/nfceweb/consultarNFCe.jsp?")
		ElseIf cEstCob == "MA"
			cUrl := "http://www.nfce.sefaz.ma.gov.br/portal/consultarNFCe.jsp?"
		ElseIf cEstCob == "MT"
			cUrl := IIF(lUrlChave,"http://www.sefaz.mt.gov.br/nfce/consultanfce","http://www.sefaz.mt.gov.br/nfce/consultanfce?")
		ElseIf cEstCob == "RN"			
			cURL := "http://nfce.set.rn.gov.br/consultarNFCe.aspx?"
		ElseIf cEstCob == "RS"
			cURL := "https://www.sefaz.rs.gov.br/NFCE/NFCE-COM.aspx?"
		ElseIf cEstCob == "SE"
			cUrl := "http://www.nfce.se.gov.br/portal/consultarNFCe.jsp?"
		ElseIf cEstCob == "PB"
			cURL := IIf(lURLChave, "www.receita.pb.gov.br/nfce", "http://www.receita.pb.gov.br/nfce?")
		ElseIf cEstCob == "SP"
			cURL := IIf(lURLChave, "https://www.nfce.fazenda.sp.gov.br/NFCeConsultaPublica/Paginas/ConsultaPublica.aspx", "https://www.nfce.fazenda.sp.gov.br/NFCeConsultaPublica/Paginas/ConsultaQRCode.aspx?")
		ElseIf cEstCob == "RJ"
			cURL := IIF(lUrlChave,"http://nfce.fazenda.rj.gov.br/consulta","http://www4.fazenda.rj.gov.br/consultaNFCe/QRCode?")
		ElseIf cEstCob == "RO"
			cURL := IIF(lUrlChave,"http://www.nfce.sefin.ro.gov.br","http://www.nfce.sefin.ro.gov.br/consultanfce/consulta.jsp?")
		ElseIf cEstCob == "PR"
			If cMvVerNFCe >= "4.00"
				cURL := IIf(lURLChave,"http://www.fazenda.pr.gov.br", "http://www.fazenda.pr.gov.br/nfce/qrcode?")//4.00
			Else
				cURL := IIf(lURLChave,"http://www.fazenda.pr.gov.br/", "http://www.dfeportal.fazenda.pr.gov.br/dfe-portal/rest/servico/consultaNFCe?")//3.10
			Endif
		ElseIf cEstCob == "DF"
			cURL := IIf(lURLChave,"http://dec.fazenda.df.gov.br/NFCE/", "http://dec.fazenda.df.gov.br/ConsultarNFCe.aspx?")
		ElseIf cEstCob == "RR"
			cURL := IIf(lURLChave,"https://www.sefaz.rr.gov.br/nfce/servlet/wp_consulta_nfce", "https://www.sefaz.rr.gov.br/nfce/servlet/qrcode?")
		ElseIf cEstCob == "PA"
			cURL := IIf(lURLChave,"https://appnfc.sefa.pa.gov.br/portal/view/consultas/nfce/consultanfce.seam", "https://appnfc.sefa.pa.gov.br/portal/view/consultas/nfce/nfceForm.seam?")
		ElseIf cEstCob == "BA"
			cURL := IIf(lURLChave,"http://nfe.sefaz.ba.gov.br/servicos/nfce/default.aspx", "http://nfe.sefaz.ba.gov.br/servicos/nfce/modulos/geral/NFCEC_consulta_chave_acesso.aspx?")
		ElseIf cEstCob == "PI"
			cURL := "http://webas.sefaz.pi.gov.br/nfceweb/consultarNFCe.jsf?"
		ElseIf cEstCob == "ES"
			cURL := IIf(lURLChave,"http://app.sefaz.es.gov.br/ConsultaNFCe", "http://app.sefaz.es.gov.br/ConsultaNFCe/qrcode.aspx?")
		ElseIf cEstCob == "CE"
			cURL := IIf(lURLChave,"Link de consulta publica nใo disponibilizado pelo Sefaz-CE", "http://nfce.sefaz.ce.gov.br/pages/ShowNFCe.html?")
		ElseIf cEstCob == "GO"
			cURL := "http://nfe.sefaz.go.gov.br/nfeweb/sites/nfce/danfeNFCe?"
		ElseIf cEstCob == "AL"
			cURL := IIf(lURLChave,"http://nfce.sefaz.al.gov.br/consultaNFCe.htm", "http://nfce.sefaz.al.gov.br/QRCode/consultarNFCe.jsp?")
		ElseIf cEstCob == "PE"
			cURL := "http://nfce.sefaz.pe.gov.br/nfce-web/consultarNFCe?"
		ElseIf cEstCob == "MS"
			cURL := IIf(lURLChave, "http://www.dfe.ms.gov.br/nfce", "http://www.dfe.ms.gov.br/nfce/qrcode?")
		ElseIf cEstCob == "AP"
			cURL := IIf(lURLChave, "https://www.sefaz.ap.gov.br/sate/seg/SEGf_AcessarFuncao.jsp?cdFuncao=FIS_1261", "https://www.sefaz.ap.gov.br/nfce/nfcep.php?")
		ElseIf cEstCob == "TO"
			cURL := IIf(lURLChave, "http://apps.sefaz.to.gov.br/portal-nfce/consultarNFCe.jsf", "http://apps.sefaz.to.gov.br/portal-nfce/qrcodeNFCe?")
		EndIf
	
	Else //URLs para Ambiente de Homologacao

		If cEstCob == "AC"
			cUrl := IIF(lUrlChave,"http://www.sefaznet.ac.gov.br/nfce", "http://hml.sefaznet.ac.gov.br/nfce/qrcode?") //URL definida no Documento do Projeto "http://hml.sefaznet.ac.gov.br"
		ElseIf 	cEstCob == "AM"
			cURL := "http://homnfce.sefaz.am.gov.br/nfceweb/consultarNFCe.jsp?"
		ElseIf cEstCob == "MA"
			cUrl := "http://www.hom.nfce.sefaz.ma.gov.br/portal/consultarNFCe.jsp?"
		ElseIf cEstCob == "MT"
			cURL := "http://homologacao.sefaz.mt.gov.br/nfce/consultanfce?"
		ElseIf cEstCob == "RN"			
			cURL := "http://hom.nfce.set.rn.gov.br/consultarNFCe.aspx?"
		ElseIf cEstCob == "RS"
			cURL := "https://www.sefaz.rs.gov.br/NFCE/NFCE-COM.aspx?"
		ElseIf cEstCob == "SE"
			cUrl := "http://www.hom.nfe.se.gov.br/portal/consultarNFCe.jsp?"
		ElseIf cEstCob == "PB"
			cURL := IIf(lURLChave, "www.receita.pb.gov.br/nfce", "http://www.receita.pb.gov.br/nfcehom?")
		ElseIf cEstCob == "SP"
			cURL := IIf(lURLChave,"https://www.homologacao.nfce.fazenda.sp.gov.br/NFCeConsultaPublica/Paginas/ConsultaPublica.aspx", "https://www.homologacao.nfce.fazenda.sp.gov.br/NFCeConsultaPublica/Paginas/ConsultaQRCode.aspx?")
		ElseIf cEstCob == "RJ"
			cURL := IIF(lUrlChave,"http://nfce.fazenda.rj.gov.br/consulta", "http://www4.fazenda.rj.gov.br/consultaNFCe/QRCode?")
		ElseIf cEstCob == "RO"
			cURL := IIF(lUrlChave,"http://www.nfce.sefin.ro.gov.br", "http://www.nfce.sefin.ro.gov.br/consultanfce/consulta.jsp?")
		ElseIf cEstCob == "PR"
			If cMvVerNFCe >= "4.00"
				cURL := IIf(lURLChave,"http://www.fazenda.pr.gov.br", "http://www.fazenda.pr.gov.br/nfce/qrcode?")//4.00
			Else
				cURL := IIf(lURLChave,"http://www.fazenda.pr.gov.br/", "http://www.dfeportal.fazenda.pr.gov.br/dfe-portal/rest/servico/consultaNFCe?")//3.10
			Endif
		ElseIf cEstCob == "DF"
			cURL := IIf(lURLChave,"http://dec.fazenda.df.gov.br/NFCE/", "http://dec.fazenda.df.gov.br/ConsultarNFCe.aspx?")
		ElseIf cEstCob == "RR"
			cURL :=	IIf(lURLChave,"http://200.174.88.103:8080/nfce/servlet/wp_consulta_nfce", "http://200.174.88.103:8080/nfce/servlet/qrcode?")
		ElseIf cEstCob == "PA"
			cURL := IIf(lURLChave,"https://appnfc.sefa.pa.gov.br/portal-homologacao/view/consultas/nfce/consultanfce.seam", "https://appnfc.sefa.pa.gov.br/portal-homologacao/view/consultas/nfce/nfceForm.seam?")
		ElseIf cEstCob == "BA"
			cURL := IIf(lURLChave,"http://hnfe.sefaz.ba.gov.br/servicos/nfce/default.aspx", "http://hnfe.sefaz.ba.gov.br/servicos/nfce/modulos/geral/NFCEC_consulta_chave_acesso.aspx?")
		ElseIf cEstCob == "PI"
			cURL := "http://webas.sefaz.pi.gov.br/nfceweb-homologacao/consultarNFCe.jsf?"
		ElseIf cEstCob == "ES"
			cURL := IIf(lURLChave,"http://homologacao.sefaz.es.gov.br/ConsultaNFCe", "http://homologacao.sefaz.es.gov.br/ConsultaNFCe/qrcode.aspx?")
		ElseIf cEstCob == "CE"
			cURL := IIf(lURLChave,"Link de consulta publica nใo disponibilizado pelo Sefaz-CE", "http://nfceh.sefaz.ce.gov.br/pages/ShowNFCe.html?")
		ElseIf cEstCob == "GO"
			cURL := "http://homolog.sefaz.go.gov.br/nfeweb/sites/nfce/danfeNFCe?"
		ElseIf cEstCob == "AL"
			cURL := IIf(lURLChave,"http://nfce.sefaz.al.gov.br/consultaNFCe.htm", "http://nfce.sefaz.al.gov.br/QRCode/consultarNFCe.jsp?")
		ElseIf cEstCob == "PE"
			cURL := "http://nfcehomolog.sefaz.pe.gov.br/nfce-web/consultarNFCe?"
		ElseIf cEstCob == "MS"
			cURL := IIf(lURLChave, "http://www.dfe.ms.gov.br/nfce", "http://www.dfe.ms.gov.br/nfce/qrcode?")
		ElseIf cEstCob == "AP"
			cURL := IIf(lURLChave, "http://homologacao.sefaz.ap.gov.br/sate/seg/SEGf_AcessarFuncao.jsp?cdFuncao=FIS_1261", "https://www.sefaz.ap.gov.br/nfcehml/nfce.php?")
		ElseIf cEstCob == "TO"
			cURL := IIf(lURLChave, "http://apps.sefaz.to.gov.br/portal-nfce-homologacao/consultarNFCe.jsf", "http://apps.sefaz.to.gov.br/portal-nfce-homologacao/qrcodeNFCe?")
		EndIf

	EndIf

Return cURL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |LjSX5FPgtoบ Autor ณVarejo				 บ Data ณ  10/04/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna um vetor com os codigos e as frmas de pagamento	  บฑฑ
ฑฑบ				utilizadas no XML da Nota Fiscal Eletronica de Consumidor บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpA1 - Vetor com codigos e Formas de Pagamento			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjSX5FPgto(cVersao)

	Local aFormas	:= {}	//vetor multidimensional, onde [1]=Codigo FP [2]=Sigla FP [3]=Descricao FP
	Local aArea		:= GetArea()
	Local nI		:= 0
	
	Default cVersao := "4.00"

	Aadd(aFormas, {"01", "R$", ""})
	Aadd(aFormas, {"02", "CH", ""})
	Aadd(aFormas, {"03", "CC", ""})
	Aadd(aFormas, {"04", "CD", ""})
	Aadd(aFormas, {"05", "CR", ""})
	If cVersao >= "4.00"
		Aadd(aFormas, {"15", "BOL", ""})
	EndIf
	
	DbSelectArea("SX5")
	SX5->( DbSetOrder(1) )	//X5_FILIAL + X5_TABELA + X5_CHAVE
	For nI := 1 to Len(aFormas)
		If SX5->( DbSeek(xFilial("SX5") + "24" + aFormas[nI][2]) )
			aFormas[nI][3] := AllTrim( X5Descri() )
		EndIf
	Next

	RestArea(aArea)

Return aFormas


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |LjNFCeXML บ Autor	ณVarejo				 บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณFuncao responsavel em montar o XML que sera transmitido 	  บฑฑ
ฑฑบ			 | para o SEFAZ. Para cada bloco do XML, sera chamado uma	  บฑฑ
ฑฑบ			 | funcao distinta.											  บฑฑ
ฑฑบ			 |O XML esta de acordo com a NT2013.005 v1.03		  		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณcXML - XML layout 3.10 (NT2013.005 v1.03)   				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjNFCeXML(cChvNFCe)

	Local cXML			:= ""	//XML que sera transmitido ao SEFAZ
	Local cMvVerNFCe	:= ""
	Local aGetMvTSS 	:= {}

	Default cChvNFCe:= ""
	
	//Obtemos a versao da NFC-e do TSS
	aGetMvTSS := LjGetMVTSS("MV_VERNFCE")
	If aGetMvTSS[1]
		cMvVerNFCe := AllTrim( aGetMvTSS[2] )
		
		//Atualiza parโmetro MV_VERNFCE para manter legado, apesar de considerar sempre a versใo do TSS		
		If AllTrim(cMvVerNFCe) <> AllTrim(SuperGetMv("MV_VERNFCE",, "4.00")) 
			PutMv("MV_VERNFCE" , cMvVerNFCe)
		EndIf
	EndIf
	
	cXML += '<?xml version="1.0" encoding="UTF-8"?>'

	//A. Dados da Nota Fiscal eletronica
	cXML += '<NFe xmlns="http://www.portalfiscal.inf.br/nfe">'
	cXML += '<infNFe versao="' + cMvVerNFCe + '" Id="NFe' + cChvNFCe + '">'

	//B. Identificacao da Nota Fiscal eletronica
	cXML += LjNFCeIde(cChvNFCe)

	//C. Identificacao do Emitente
	cXML += LjNFCeEmi()

	//E.Identificacao do Destinatario
	cXML += LjNFCeDes()

	//GA. Autoriza็ใo para obter XML - *implementacao futura
	//cXML += LjNFCeXAut()

	//H. Detalhamento de Produtos e Servi็os da NF-e
	cXML += LjNFCeDet()

	//W. Total da NF-e
	cXML += LjNFCeTot()

	//X. Informacoes do Transporte da NF-e
	cXML += LjNFCeTra()

	//YA. Formas de Pagamento
	cXML += LjNFCePag()

	//Z. Informa็๕es Adicionais da NF-E
	cXML += LjNFCeInfA()

	cXML += '</infNFe>'

	/* O XML passado como parametro nao possui o fechamento da tag <NFe>, por isso a fechamos manualmente,
	pois sem ela, nao seria possivel realizar o parser para obter as informacoes do XML montado ate aqui */
	//ZX. Informa็๕es Suplementares da Nota Fiscal
	cXML += LjNFCeSupl(cXML + '</NFe>')

	cXML += '</NFe>'

	// reseta as variaveis usadas na montagem do XML
	LjNFCeClr(2)

Return cXML


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |LjNFCeIde บ Autor	ณVarejo				 บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณAlimenta o bloco "B. Identificacao da NFe"				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณcXML - XML com o bloco B, layout 3.10 (NT2013.005 v1.03)    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjNFCeIde( cChvNFCe )

	Local cXML			:= ""
	Local aGetMvTSS		:= ""
	Local cMvAmbNFCe	:= ""
	Local cMvModNFCe	:= ""
	Local cIndPag		:= ""	//indicador da forma de pagamento
	Local cTipoFrete	:= ""	//Tipo do Frete (Sem Frete/ CIF / FOB)
	Local nRegSL4		:= 0	//quantidade de registros de forma de pagamento
	Local aAreaSF4		:= {}
	Local aAreaSL4		:= {}
	Local cUFEmit		:= ""
	Local cMvVerNFCe	:= ""
	
	//Obtemos a versao da NFC-e do TSS
	aGetMvTSS := LjGetMVTSS("MV_VERNFCE")
	If aGetMvTSS[1]
		cMvVerNFCe := AllTrim(aGetMvTSS[2])
	EndIf
		
	//Obtemos a e MODALIDADE do TSS
	aGetMvTSS := LjGetMVTSS("MV_MODNFCE","1")
	If aGetMvTSS[1]
		cMvModNFCe := SubStr( aGetMvTSS[2], 1, 1 )
		If cMvModNFCe == "2"
			cMvModNFCe := "9"
		EndIf
	EndIf
	
	//Obtemos o AMBIENTE do TSS
	aGetMvTSS := LjGetMVTSS("MV_AMBNFCE","2")
	If aGetMvTSS[1]
		cMvAmbNFCe := SubStr( aGetMvTSS[2], 1, 1 )
	EndIf
	
	// Carregamos os dados de todos os itens da venda, pois sera necessario verificar se ha frete em algum item,
	// pois se houver, sera considerada uma venda com Entrega em Domicilio
	If ValType(aItensNFCe) == "U"
		LjHeaderIt()	//carrega os campos na primeira posicao do array
		LjColsItem(SL1->L1_FILIAL, SL1->L1_NUM)	//carrega os valores dos campos nas demais posicoes
	EndIf

	//obtemos o tipo do frete
	cTipoFrete := LjTpFrete( SL1->L1_TPFRET )

	//tratamento para CNPJF e Estado de Entrega/Cobran็a
	cUFEmit	:= iIf( !lEndFis, SM0->M0_ESTCOB, SM0->M0_ESTENT )

	aAreaSF4 := SF4->( GetArea() )
	
	If !(cMvVerNFCe >= "4.00")

		aAreaSL4 := SL4->( GetArea() )

		SL4->( dbSetOrder(1) )	//L4_FILIAL + L4_NUM
		if SL4->( dbSeek(xFilial("SL4") + SL1->L1_NUM) )
			While !SL4->( EoF() ) .AND. xFilial("SL4") + SL1->L1_NUM == SL4->L4_FILIAL + SL4->L4_NUM .AND. Empty(SL4->L4_ORIGEM)
				nRegSL4++
				SL4->( dbSkip() )
			End
		else
			nRegSL4	:= 0
		endif

		do case
			case nRegSL4 == 1
				cIndPag	:= "0"	//0 = A Vista
			case nRegSL4 <= 0
				cIndPag	:= "2"	//2 = Outros
			otherwise
				cIndPag	:= "1"	//1 = A Prazo
		endcase

		RestArea( aAreaSL4)
	EndIf

	//
	//	B - Identificacao da Nota Fiscal Eletronica
	//
	cXML += '<ide>'
	cXML += 	'<cUF>' + LjCodIBGE( cUFEmit ) + '</cUF>'
	cXML += 	'<cNF>' + StrZero( Val(SubStr(SL1->L1_DOC, 2, 8)), 8 ) + '</cNF>'
	cXML += 	'<natOp>VENDA</natOp>'
	If ! (cMvVerNFCe >= "4.00")
		cXML += '<indPag>' + cIndPag + '</indPag>'
	EndIf
				//Modelo da NFC-e: 65
	cXML += 	'<mod>65</mod>'
	cXML += 	'<serie>' + cValToChar( Val(SL1->L1_SERIE) ) + '</serie>'
	cXML += 	'<nNF>' + cValToChar( Val(SL1->L1_DOC) ) + '</nNF>'
	cXML += 	'<dhEmi>' + LjConvUTC(SL1->L1_EMISNF, SL1->L1_HORA) + '</dhEmi>'
				//Tipo de Operacao: 1=Saida
	cXML += 	'<tpNF>1</tpNF>'
				//Local de destino da operacao: 1=Operacao Interna
	cXML += 	'<idDest>1</idDest>'
	cXML += 	'<cMunFG>' + AllTrim(SM0->M0_CODMUN) + '</cMunFG>'
				//Formato de Impressao do DANFE: 4=Impressao ou 5=Mensagem Eletronica
	cXML += 	'<tpImp>4</tpImp>'
	cXML += 	'<tpEmis>' + cMvModNFCe + '</tpEmis>'
	cXML += 	'<cDV>' + SubStr( cChvNFCe, Len(cChvNFCe) ) + '</cDV>'
	cXML += 	'<tpAmb>' + cMvAmbNFCe + '</tpAmb>'
				//Finalidade de emissao da NFC-e: 1=Normal
	cXML += 	'<finNFe>1</finNFe>'
				//Indica operacao com Consumidor final: 1=Consumidor Final
	cXML += 	'<indFinal>1</indFinal>'
				//Indica operacao Presencial: 1=Operacao Presencial ou 4-Entrega em Domicilio
	cXML += 	'<indPres>' + IIf(cTipoFrete $ "C|F", "4", "1") + '</indPres>'
				//Processo de emissao da NFC-e: 0=Emissao de NF-e com aplicativo do contribuinte;
	cXML += 	'<procEmi>0</procEmi>'
				//Versใo do aplicativo emissor de NFC-e.
	cXML += 	'<verProc>12</verProc>'

	//Preencher somente se tiver em CONTINGENCIA
	If cMvModNFCe $ "5|9"
		cXML += '<dhCont>' + LjConvUTC(SL1->L1_EMISNF, SL1->L1_HORA) + '</dhCont>'
		cXML += '<xJust>ENTRADA EM CONTINGENCIA</xJust>'
	EndIf


	cXML += '</ide>'
	
	//retiramos os acentos e codificamos o XML conforme as normas do UTF-8
	If ExistFunc("LjRmvChEs")
		cXML := LjRmvChEs(cXML)
	Else
		cXML :=  RmvChrEsp(cXML)
	EndIf
	cXML := EnCodeUTF8(cXML)

	//Restauramos a area
	RestArea( aAreaSF4)
	
Return cXML

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  |LjNFCeEmi บ Autor	ณVarejo				 บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณAlimenta o bloco "C. Identifica็ใo do Emitente da NFe"	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณcXML - XML com o bloco C, layout 3.10 (NT2013.005 v1.03)    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function LjNFCeEmi()

	Local cCompl	:= ""	//conteudo da tag xCpl
	Local cNro		:= ""	//conteudo da tag nro
	Local cLgr		:= ""	//conteudo da tag xLgr
	Local cFoneDest	:= ""	//conteudo da tag fone
	Local cXML		:= ""
	Local cCodReg	:= SuperGetMv( "MV_CODREG" ,, "1" )
	Local aEndCob	:= {}	//array com Logradouro[C], Numero[N], Numero[C] e Complemento[C] de Cobran็a
	Local aEndEnt	:= {}	//array com Logradouro[C], Numero[N], Numero[C] e Complemento[C] de Entrega
	Local aTelEmi	:= {}	//array com DDI[N], DDD[N] e Telefone[N]
	
	If ExistFunc("LjFiGetEnd")
		aEndEnt := LjFiGetEnd( SM0->M0_ENDENT, SM0->M0_ESTENT, .T. )
		aEndCob := LjFiGetEnd( SM0->M0_ENDCOB, SM0->M0_ESTCOB, .T. )
		aTelEmi := LjFiGetTel( SM0->M0_TEL )
	Else
		aEndEnt := FisGetEnd( SM0->M0_ENDENT, SM0->M0_ESTENT )
		aEndCob := FisGetEnd( SM0->M0_ENDCOB, SM0->M0_ESTCOB )
		aTelEmi := FisGetTel( SM0->M0_TEL )
	EndIf

	//tratamento para o Logradouro
	If lEndFis
		cLgr := aEndEnt[1]
	Else
		cLgr := aEndCob[1]
	EndIf
	cLgr := Left( AllTrim(cLgr), 60 )

	//tratamento para o Numero
	If lEndFis
		If aEndEnt[2] <> 0
			cNro := AllTrim( aEndEnt[3] )
		Else
			cNro += "SN"
		Endif
	Else
		If aEndCob[2] <> 0
			cNro := AllTrim( aEndCob[3] )
		Else
			cNro := "SN"
		EndIf
	EndIf

	//tratamento para Complemento
	If lEndFis
		If !Empty( SM0->M0_COMPENT )
			cCompl := SM0->M0_COMPENT
		Else
			cCompl := aEndEnt[4]
		EndIf
	Else
		If !Empty( SM0->M0_COMPCOB )
			cCompl := SM0->M0_COMPCOB
		Else
			cCompl := aEndCob[4]
		EndIf
	EndIf
	cCompl := AllTrim( cCompl )

	//tratamento para Telefone
	cFoneDest := IIF( aTelEmi[2] > 0, Left(cValToChar(aTelEmi[2]), 3), "") //Codigo da Area
	cFoneDest += IIF( aTelEmi[3] > 0, Left(cValToChar(aTelEmi[3]), 9), "") //Codigo do Telefone
	
	//no schema do XML, o fone deve ser maior que 6 e menor que 14
	cFoneDest := AllTrim(cFoneDest)
	If Len(cFoneDest) < 6 .OR. Len(cFoneDest) > 14
		cFoneDest := ""
	EndIf

	//
	// C. Identificacao do Emitente da Nota Fiscal Eletronica
	//
	cXML +=	'<emit>'
	cXML +=		'<CNPJ>' + AllTrim( SM0->M0_CGC ) + '</CNPJ>'
	cXML +=		'<xNome>' + AllTrim( SM0->M0_NOMECOM ) + '</xNome>'
	cXML +=		'<xFant>' + AllTrim( SM0->M0_NOME ) + '</xFant>'
	cXML +=		'<enderEmit>'
	cXML +=			'<xLgr>' + cLgr + '</xLgr>'
	cXML +=			'<nro>' + cNro+ '</nro>'

	//so informamos a tag <xCpl>, caso haja complemento
	If !Empty( cCompl )
		cXML +=		'<xCpl>' + cCompl + '</xCpl>'
	EndIf

	cXML +=			'<xBairro>' + AllTrim( Iif(!lEndFis, SM0->M0_BAIRCOB, SM0->M0_BAIRENT) ) + '</xBairro>'
	cXML +=			'<cMun>' + AllTrim( SM0->M0_CODMUN ) + '</cMun>'
	cXML +=			'<xMun>' + AllTrim( Iif(!lEndFis, SM0->M0_CIDCOB, SM0->M0_CIDENT) ) + '</xMun>'
	cXML +=			'<UF>' + AllTrim( Iif(!lEndFis, SM0->M0_ESTCOB, SM0->M0_ESTENT) ) + '</UF>'
	cXML +=			'<CEP>' + AllTrim( Iif(!lEndFis, SM0->M0_CEPCOB, SM0->M0_CEPENT) ) + '</CEP>'
	cXML +=			'<cPais>1058</cPais>'
	cXML +=			'<xPais>BRASIL</xPais>'

	If !Empty(cFoneDest)
		cXML +=		'<fone>' + cFoneDest + '</fone>' 		//DDD + Telefone
	EndIf

	cXML +=		'</enderEmit>'
	cXML +=		'<IE>' + AllTrim( SM0->M0_INSC )  + '</IE>'	//Somente algarismos
	
				//<cIEST></cIEST>
				//Rejeicao C18-10: NFC-e nao deve informar IE de Substituto Tributario

	//Inscricao Municipal
	if !Empty( AllTrim( SM0->M0_INSCM ) )
		cXML +=	'<IM>' + AllTrim( SM0->M0_INSCM ) + '</IM>'
		cXML +=	'<CNAE>' + AllTrim( SM0->M0_CNAE ) + '</CNAE>'
	endif

	cXML +=		'<CRT>' + cCodReg + '</CRT>'
	cXML +=	'</emit>'
	
	//retiramos os acentos e codificamos o XML conforme as normas do UTF-8
	If ExistFunc("LjRmvChEs")
		cXML := LjRmvChEs(cXML)
	Else
		cXML :=  RmvChrEsp(cXML)
	EndIf
	cXML := EnCodeUTF8(cXML)

Return cXML



// D. Identifica็ใo do Fisco Emitente da NF-e
// INSERIR COMENTARIO


/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  |LjNFCeDes บ Autor	ณVarejo				 บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณAlimenta o bloco "E. Identificacao do Destinatario da NFe"  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณcXML - XML com o bloco E, layout 3.10 (NT2013.005 v1.03)    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿/*/
Static Function LjNFCeDes()

	Local cCliPad	:= SuperGetMV( "MV_CLIPAD" ,, "000001" )	//cliente padrao
	Local cLojaPad	:= SuperGetMV( "MV_LOJAPAD",, "01" )		//loja padrao
	Local aGetMvTSS	:= {}
	Local cMvAmbNFCe:= ""
	Local cXML		:= ""
	Local cCPFCNPJ	:= ""	//conteudo da tag CPNJ/CPF
	Local cNome		:= ""	//conteudo da tag xNome
	Local cCPais	:= ""	//conteudo da tag cPais
	Local cXPais	:= ""	//conteudo da tag xPais
	Local cFone		:= ""	//conteudo da tag fone
	Local aArea		:= {}
	Local aAreaSA1	:= {}
	Local aDest		:= {}	//array com as informa็๕es: [1]xLgr/[2]nro(N)/[3]nro(C)/[4]xCpl
	Local aFone		:= {}
	Local lPosCGCCli:= SL1->(ColumnPos("L1_CGCCLI")) > 0
	Local cCGCCli	:= ""

	aArea	:= GetArea()
	aAreaSA1:= SA1->( GetArea() )
	
	//Obtemos o AMBIENTE configurado no TSS
	aGetMvTSS := LjGetMVTSS("MV_AMBNFCE","2")
	If aGetMvTSS[1]
		cMvAmbNFCe := SubStr( aGetMvTSS[2], 1, 1 )
	EndIf
	
	//no Controle de Lojas, nesse momento o CPF/CNPJ digitado somente estแ em mem๓ria
	If NMODULO == 12 .AND. Type("M->LQ_CGCCLI") == "C"
		cCGCCli := AllTrim(M->LQ_CGCCLI)
	Else
		cCGCCli := AllTrim(SL1->L1_CGCCLI)
	EndIf
	
	If !Empty(AllTrim(cCGCCli))
	
		DbSelectArea("SA1")
		SA1->( dbSetOrder( 1 ) )

		If	SA1->(DbSeek(xFilial("SA1") + SL1->L1_CLIENTE + SL1->L1_LOJA)) ;
				.AND. ((AllTrim(SL1->L1_CLIENTE) + AllTrim(SL1->L1_LOJA)) <> (AllTrim(cCliPad) + AllTrim(cLojaPad))) ;
				.AND. !Empty(SA1->A1_CGC) .And. (AllTrim(SA1->A1_CGC) == AllTrim(cCGCCli))
	
			If lPosCGCCli .AND. (Len(cCGCCli) > 0 .AND. Len(cCGCCli) <= 14)
				cCPFCNPJ := cCGCCli
			Else
				cCPFCNPJ := AllTrim( SA1->A1_CGC )
			EndIf
	
			//Em ambiente de HOMOLOGACAO, o nome deve ser: NF-E EMITIDA EM AMBIENTE DE HOMOLOGACAO - SEM VALOR FISCAL
			If cMvAmbNFCe == "2"
				cNome := "NF-E EMITIDA EM AMBIENTE DE HOMOLOGACAO - SEM VALOR FISCAL"
			Else
				cNome := AllTrim( SA1->A1_NOME )
			EndIf
	
			//
			// X M L
			//
			cXML += "<dest>"
	
			If Len(cCPFCNPJ) < 14
				cXML += "<CPF>" + cCPFCNPJ + "</CPF>"
			Else
				cXML += "<CNPJ>" + cCPFCNPJ + "</CNPJ>"
			EndIf
	
			cXML += 	"<xNome>" + cNome + "</xNome>"
	
			//---------------------------------------------------------------------------------------------------------
			// A principio, as NFC-e serao emitidas como se o comprador estivesse presente no estabelecimento comercial
			//(indPres=1), ou seja, nao utilizaremos nenhuma tag referente a Entrega a Domicilio (indPres=4)
			//---------------------------------------------------------------------------------------------------------
			
			//Para vendas acima de R$10.000, ้ necessแrio informar o grupo <enderDest>.
			//Como sใo tags obrigat๓rias, antes de preenche-las, validamos se todos os campos estใo preenchidos
			If !Empty(SA1->A1_END) .AND. !Empty(SA1->A1_BAIRRO) .AND. !Empty(SA1->A1_EST) .AND. !Empty(SA1->A1_COD_MUN)
	
				//retorna [1]xLgr [2]nro(N) [3]nro(C) [4](xCpl), sendo que no A1_END, 
				//o n๚mero deve ser separado por virgula e o complemento por um espa็o em branco
				If ExistFunc("LjFiGetEnd")
					aDest := LjFiGetEnd( AllTrim(SA1->A1_END), Nil, .T. )
					aFone := LjFiGetTel(SA1->A1_DDI + SA1->A1_DDD + SA1->A1_TEL)
				Else
					aDest := FisGetEnd( AllTrim(SA1->A1_END) )
					aFone := FisGetTel(SA1->A1_DDI + SA1->A1_DDD + SA1->A1_TEL)
				EndIf
				
				//o valor da tag xLgr deve possuir mais de um caracter 
				If Len( aDest[1] ) < 2
					aDest[1] := "LOGRADOURO: " + aDest[1]
				Else
					aDest[1] := PadR( aDest[1], 60 )
				EndIf
			
				If Empty(aDest[3]) .OR. aDest[3] == "0"
					aDest[3] := "SN"
				EndIf
	
				//tag <cPais> e <xPais>
				If Empty( SA1->A1_PAIS )
					cCPais := "1058"
					cXPais := "BRASIL"
				Else
					cCPais := Alltrim( Posicione("SYA", 1, xFilial("SYA") + SA1->A1_PAIS, "YA_SISEXP") )
					cCPais := Iif( Empty(cCPais), "1058", cCPais)
					
					cXPais := AllTrim( Posicione("SYA", 1, xFilial( "SYA" ) + SA1->A1_PAIS, "YA_DESCR") )
					cXPais := Iif( Empty(cXPais), "BRASIL", cXPais )
				EndIf
	
				//tag <fone>
				cFone := IIF( aFone[1] > 0, Left(cValToChar(aFone[1]) ,3), "" ) // C๓digo do Pais
				cFone += IIF( aFone[2] > 0, Left(cValToChar(aFone[2]) ,3), "" ) // C๓digo da มrea
				cFone += IIF( aFone[3] > 0, Left(cValToChar(aFone[3]) ,9), "" ) // C๓digo do Telefone
	
				cXML += "<enderDest>"
				cXML += 	"<xLgr>" + AllTrim( aDest[1] ) + "</xLgr>"
				cXML += 	"<nro>" + AllTrim( aDest[3] ) + "</nro>"
				cXML += 	"<xBairro>" + AllTrim(SA1->A1_BAIRRO) + "</xBairro>"
				cXML += 	"<cMun>" + LjCodIBGE(SA1->A1_EST, SA1->A1_COD_MUN) + "</cMun>"
				cXML += 	"<xMun>" + AllTrim(SA1->A1_MUN) + "</xMun>"
				cXML += 	"<UF>" + AllTrim(SA1->A1_EST) + "</UF>"
				If !Empty(SA1->A1_CEP)
					cXML += "<CEP>" + AllTrim(SA1->A1_CEP) + "</CEP>"
				EndIf
				cXML += 	"<cPais>" + cCPais + "</cPais>"
				cXML += 	"<xPais>" + cXPais + "</xPais>"
				If !Empty(cFone)
					cXML +=	"<fone>" + Alltrim(cFone) + "</fone>"
				EndIf
				cXML += "</enderDest>"
			EndIf
	
			//No caso de NFC-e informar indIEDest=9(Nao Contribuinte) e nao informar a tag <IE> do destinatario
			cXML += 	"<indIEDest>9</indIEDest>"
	        
			//<ISUF></ISUF>
			//Rejeicao E18-10: NFC-e com Inscricao SUFRAMA
			
			//a tag <IM> eh um campo opcional, pode ser informado na NF-e conjugada
			
			If !Empty( SA1->A1_EMAIL )
				cXML += "<email>" + AllTrim( SA1->A1_EMAIL ) + "</email>"
			EndIf
	
			cXML += "</dest>"
	
		Else
				
			If lPosCGCCli .AND. !Empty(cCGCCli)
	
				cXML +=	"<dest>"
	
				If Len(cCGCCli) < 14
					cXML += "<CPF>" + cCGCCli + "</CPF>"
				Else
					cXML += "<CNPJ>" + cCGCCli + "</CNPJ>"
				Endif
	
				If cMvAmbNFCe == "2"
					cXML += "<xNome>NF-E EMITIDA EM AMBIENTE DE HOMOLOGACAO - SEM VALOR FISCAL</xNome>"
				EndIf
	
				cXML += 	"<indIEDest>9</indIEDest>"
	
				cXML += "</dest>"
	
			EndIf
	
		EndIf
	
		//retiramos os acentos e codificamos o XML conforme as normas do UTF-8
		If ExistFunc("LjRmvChEs")
			cXML := LjRmvChEs(cXML)
		Else
			cXML :=  RmvChrEsp(cXML)
		EndIf
		cXML := EnCodeUTF8(cXML)
	EndIf
	
	//restaura as areas
	RestArea(aArea)
	RestArea(aAreaSA1)

Return cXML


// F. Identificacao do Local de Retirada
// (Informar somente se diferente do endereco do remetente)


// G. Identificacao do Local de Entrega
// (Informar somente se diferente do endereco do destinatario)


/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  |LjNFCeXAutบ Autor	ณVarejo				 บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณAlimenta o bloco "GA. Autorizacao para obter XML".		  บฑฑ
ฑฑบ			  Pode-se informar ate 10 CPF/CNPJ, porem utilizamos somente 1บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณcXML - XML com o bloco GA, layout 3.10 (NT2013.005 v1.03)   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿/*/
Static Function LjNFCeXAut()

	Local cXML 		 := ""
	Local lPosCgcCli := SL1->( ColumnPos("L1_CGCCLI") ) > 0

	// pode se informar ate 10 ocorrencias, porem utilizaremos somente uma
	If lPosCgcCli .AND. !Empty( SL1->L1_CGCCLI )
	
		//se o CPF/CNPJ ja existir no bloco E, ele ja esta autorizado a baixar o XML
		If AllTrim(SL1->L1_CGCCLI) <> AllTrim(SA1->A1_CGC)
			cXML += "<autXML>"
			
			If Len( AllTrim(SL1->L1_CGCCLI) ) < 14
				cXML += "<CPF>" + AllTrim(SL1->L1_CGCCLI) + "</CPF>"
			Else
				cXML += "<CNPJ>" + AllTrim(SL1->L1_CGCCLI) + "</CNPJ>"
			EndIf
	
			cXML += "</autXML>"
		EndIf
	EndIf

Return cXML


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |LjNFCeDet บ Autor	ณVarejo				 บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณAlimenta os blocos:										  บฑฑ
ฑฑบ			 |	- H. Detalhamento de Produtos e Servicos da NF-e          บฑฑ
ฑฑบ			 |	- I. Produtos e Servicos da NF-e						  บฑฑ
ฑฑบ			 |	- M. Tributos incidentes no Produto ou Servicos			  บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณcXML - XML com os blocos H|I|M v3.10 (NT2013.005 v1.03)  	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjNFCeDet()

	Local cXML			:= ""
	Local cCodBar		:= ""		//codigo de barras
	Local cTpFrete		:= ""		//tipo do Frete Sem Frete ou CIF ou FOB
	Local cCRT 			:= AllTrim( SuperGetMV("MV_CODREG",,"1") )		//Codigo do Regime Tributario
	Local cTipoSF		:= SuperGetMV("MV_LJTPSF",,"SF")			//Tipo do produto Servi็o financeiro
	Local nItem			:= 0		//contador de item
	Local nPosIt		:= 0		//posicao do item dentro do array aICMSST
	Local aAreaSF4		:= {}
	Local cCodProd 		:= ""
	Local cDescriProd	:= ""
	Local cSitTrib		:= ""
	Local nQuant		:= 0
	Local nVrUnit		:= 0
	Local nDesconto		:= 0
	Local nVlrItem		:= 0
	Local nAliqICMS		:= 0							//aliquota do ICMS
	Local nAcrescimo	:= 0
	Local lLj7013		:= ExistBlock("LJ7013")		    //Indica se existe o ponto de entrada
	Local nTotImpFED	:= 0
	Local nTotImpEST	:= 0
	Local nTotImpMUN	:= 0
	Local aGetMvTSS		:= {}
	Local cMvAmbNFCe	:= ""
	Local lDescICM		:= SL2->(ColumnPos("L2_DESCICM")) > 0  .AND. SL2->(ColumnPos("L2_MOTDICM")) > 0
	Local cMvCodBar		:= AllTrim( SuperGetMv("MV_CODBAR",,"N") )
	Local lLJ7099		:= ExistBlock("LJ7099")	//ponto de entrada para retorno de produto especifico (Grupo J)
	Local cXMLGrupoJ	:= ""	//string no formato XML com informa็๕es de um produto especifico
	Local lMvLjCEST		:= SuperGetMv("MV_LJCEST",,0) == 1	//indica que o CEST sera enviado independente da Situacao Tributaria
	Local cSitTribL2	:= "" // Situacao Tributaria, retirando do campo L2_CLASFIS via Substr(L2_CLASFIS,2,2) ou F4_SITTRIB
	Local nPRedICM		:= 0  // %Redu็ใo da Base do ICMS
	Local cPosIpi		:= ""
	Local cOrigL2		:= ""
	Local cL2ModBc		:= ""
	Local nI			:= 0
	Local nPosRecno		:= 0	//posicao do campo R_E_C_N_O_ no array aItensNFCe
	Local nPosTipo		:= 0	//posicao do campo _TIPO no array aItensNFCe
	Local cMvVerNFCe	:= ""
	Local nValFrete		:= 0	//valor do Frete contido no item
	Local nValSeguro	:= 0	//valor do Seguro contido no item
	Local cCodISS		:= ""	// Codigo ISS
	Local cStrAux		:= ""	// variavel auxiliar
	Local nX			:= 0	// contador
	/* Protecao para os campos */
	Local lL2TotImp 	:= SL2->(ColumnPos("L2_TOTIMP")) > 0			//verifica se existe o campo L2_TOTIMP (Lei da Transparencia)
	Local lL2CEST		:= SL2->(ColumnPos("L2_CEST")) > 0			//indica se o campo L2_CEST existe
	Local lL2ClasFis	:= SL2->(ColumnPos("L2_CLASFIS")) > 0
	Local lL2Predic		:= SL2->(ColumnPos("L2_PREDIC")) > 0
	Local lImpEntTrb 	:= .F.	//atribuido logo abaixo - utiliza a Nova Lei da Transparencia 
	Local lL2CNAE		:= SL2->(ColumnPos("L2_CNAE")) > 0//verifica a existencia do campo L2_CNAE (usado para NFC-e com Servico [Nota Fแcil Manaus] com ISS)	
	Local lL2FECP		:= SL2->(ColumnPos("L2_ALQFECP") > 0 .AND. ColumnPos("L2_VALFECP") > 0)	
	Local lL2FECPST     := SL2->(ColumnPos("L2_ALQFCST") > 0 .AND. ColumnPos("L2_VFECPST") > 0)
	Local cIndEscala    := "S" //Indicador de escala relevante
	Local nCnpjFab      := 0 //CNPJ do fabricante	
	
	//verifica se esta apto a utilizar a Nova Lei da Transparencia
	lImpEntTrb 	:= SuperGetMv("MV_ENTETRB",.F.,.F.) .AND. ;	
	SL2->(ColumnPos("L2_TOTFED")) > 0 .AND. SL2->(ColumnPos("L2_TOTEST")) > 0 .AND. SL2->(ColumnPos("L2_TOTMUN")) > 0

	nPosRecno := aScan( aItensNFCe[1], {|x| x == "R_E_C_N_O_"} )
	nPosTipo := aScan( aItensNFCe[1], {|x| x == "_TIPO"} )

	aAreaSF4 := SF4->( GetArea() )

	//Obtemos o AMBIENTE configurado no TSS
	aGetMvTSS := LjGetMVTSS("MV_AMBNFCE","2")
	If aGetMvTSS[1]
		cMvAmbNFCe := SubStr( aGetMvTSS[2], 1, 1 )
	EndIf
	
	//Obtemos a versao da NFC-e do TSS
	aGetMvTSS := LjGetMVTSS("MV_VERNFCE")
	If aGetMvTSS[1]
		cMvVerNFCe := AllTrim(aGetMvTSS[2])
	EndIf

	// inicia o array estatico com os totalizadores de ICMS
	aNFCeW02 := aClone( LjNFCeWTOT("ICMSTOT") )

	// inicia o array estatico com os totalizadores de ISSQN
	aNFCeW17 := aClone( LjNFCeWTOT("ISSQNTOT") )

	For nI := 2 to Len(aItensNFCe) 

		SL2->( DbGoTo(aItensNFCe[nI][nPosRecno]) )
		
		//Tipo do Frete
		cTpFrete := LJTpFrete( SL1->L1_TPFRET )

		//posicionamos no TES do item da venda
		SF4->( DbSeek(xFilial("SF4") + SL2->L2_TES) )

		cCodProd 		:= SL2->L2_PRODUTO
		cDescriProd		:= SL2->L2_DESCRI
		nQuant 			:= SL2->L2_QUANT
		nVrUnit			:= SL2->L2_VLRITEM
		nDesconto		:= SL2->L2_VALDESC
		cSitTrib		:= SL2->L2_SITTRIB
		cSitTribL2		:= If( lL2ClasFis .And. !Empty(SL2->L2_CLASFIS) .And. Len(SL2->L2_CLASFIS) == 3 .And. !Empty(Substr(SL2->L2_CLASFIS,2,2)), Substr(SL2->L2_CLASFIS,2,2), SF4->F4_SITTRIB)
		nVlrItem		:= SL2->L2_VLRITEM + SL2->L2_VALIPI
		nAcrescimo		:= SL2->L2_DESPESA
		nValFrete		:= Iif(cTpFrete $ "C|F", SL2->L2_VALFRE, 0)
		nValSeguro		:= SL2->L2_SEGURO
		nPRedICM		:= LjConvType( 100 - IIF(lL2Predic .And. SL2->L2_PREDIC > 0, SL2->L2_PREDIC, SF4->F4_BASEICM), 15, 2 )//%Redu็ใo da Base do ICMS

		If lLj7013
			aRetLj7013 := ExecBlock("LJ7013",.F.,.F.,{cCodProd, cDescriProd, AllTrim(Str(nQuant)), AllTrim(Str(nVrUnit)), AllTrim(Str(nDesconto)), cSitTrib, AllTrim(Str(nVlrItem)), nI-1 })
			If ValType( aRetLj7013 ) == "A" .AND. Len( aRetLj7013 ) >= 7
				cCodProd 		:= aRetLj7013[1]
				cDescriProd		:= aRetLj7013[2]
				nQuant 			:= Val(aRetLj7013[3])
				nVrUnit			:= Val(aRetLj7013[4])
				nDesconto		:= Val(aRetLj7013[5])
				cSitTrib		:= aRetLj7013[6]
				nVlrItem		:= Val(aRetLj7013[7])
			EndIf
		EndIf
		
		/*
		Alํquota de ICMS:
		Aproveitamos o campo L2_SITTRIB que armazenava a legenda do ECF, por้m esse campo ้ do tipo Caracter,
		por isso realizamos a conversใo para num้rico, assim mantendo o padrใo de conversใo no momento da montagem do XML			
		*/
		If IsDigit( SubStr(cSitTrib, 1,1) )
			nAliqICMS	:= Val( cSitTrib )
		Else
			nAliqICMS	:= Val( SubStr(cSitTrib, 2, 2) + "." + SubStr(cSitTrib, 4, 2) )
		EndIf

		//contador de item
		nItem++		

		// verifica se o Codigo de Barras ้ valido	
		If LjVldGTIN(SL2->L2_CODBAR)
			cCodBar := AllTrim(SL2->L2_CODBAR)
		Else
			cCodBar := ""
		EndIf
		
		// Se ativo parโmetro MV_CODBAR imprime na DANFE c๓digo de barras no lugar do c๓digo do produto
		If cMvCodBar == "S" .AND. !Empty(cCodBar)
			cCodProd := cCodBar
		Else
			cCodProd := AllTrim(SL2->L2_PRODUTO)
		EndIf

		//Acumuladores
		aNFCeW02[01] += SL2->L2_BASEICM
		aNFCeW02[02][1] += SL2->L2_VALICM

		//se houver desonera็ใo de ICMS, deve-se subtrair do valor total da venda
		If lDescICM
			aNFCeW02[02][2] += SL2->L2_DESCICM
			aNFCeW02[14][1] -= SL2->L2_DESCICM
		EndIf
		//itens de servico nao devem ser totalizador no vProd, pois eles usam a tag vServ
		If aItensNFCe[nI][nPosTipo] <> "_ISSQN"
			aNFCeW02[05] += nVlrItem + nDesconto + SL2->L2_DESCPRO
		EndIf
		
		aNFCeW02[06] += nValFrete	
		aNFCeW02[07] += nValSeguro
		
		aNFCeW02[08][1] += nDesconto
		aNFCeW02[08][2] += SL2->L2_DESCPRO				
		aNFCeW02[13] += nAcrescimo
		aNFCeW02[14][1] += (nVlrItem + nValFrete + nValSeguro + nAcrescimo)
		
				//
				// H. Detalhamento de Produtos e Servi็os da NF-e
				//
		
		cXML += "<det nItem='" + cValToChar(nItem) + "'>"	//maximo: 990 itens
					//
					//I. Produtos e Servicos da NF-e
					//
		cXML += 	"<prod>"
		cXML += 		"<cProd>" + AllTrim( cCodProd ) + "</cProd>"
	
		If Empty( cCodBar )
			cXml += 	'<cEAN></cEAN>'
		Else
			cXML += 	'<cEAN>' + cCodBar + '</cEAN>'
		EndIf

		If nItem == 1 .AND. cMvAmbNFCe == "2"
			cXML +=		"<xProd>NOTA FISCAL EMITIDA EM AMBIENTE DE HOMOLOGACAO - SEM VALOR FISCAL</xProd>"
		Else
			cXML +=		"<xProd>" + AllTrim(cDescriProd) + "</xProd>"
		EndIf

		// Leandro - Em alguns casos o NCN esta mandando em branco e rejeitando a NFC-e
		// Foi colocado essa protecao , porem o ideal ้ proteger na gravacao para nao deixar gravar em branco 
		cPosIpi := AllTrim( SL2->L2_POSIPI )
		If Empty(cPosIpi)
			SB1->( DbSetOrder(1) ) //B1_FILIAL+B1_COD
			SB1->( MsSeek(xFilial("SB1") + SL2->L2_PRODUTO) )
			cPosIpi := AllTrim( SB1->B1_POSIPI )
		EndIf

		cXML += 		"<NCM>" + cPosIpi + "</NCM>"		//informar NCM completa (8 posicoes) *implementacao futura(SEFAZ)

		If lL2CEST .AND. !Empty(SL2->L2_CEST) .AND. (cSitTribL2 == "60" .OR. lMvLjCEST)
			cXML += 	"<CEST>" + AllTrim(SL2->L2_CEST) + "</CEST>"
		EndIf
		
		If cMvVerNFCe >= "4.00" .AND. cCRT == "1"
            cXML +=     "<indEscala>" + cIndEscala + "</indEscala>"
            
            If cIndEscala == "N" //S๓ preenchido quando indEscala = N
                cXML +=     "<CNPJFab>" + LjConvType( nCnpjFab, 14 ) + "</CNPJFab>" 
            EndIf                                                                        
        EndIf
						//<NVE></NVE>				//Codificacao opcional que detalha alguns NCM
						//<EXTIPI></EXTIPI>			//Tabela de Incidencia do Imposto sobre Produtos Industrializados
	
		cXML += 		"<CFOP>" + AllTrim( SL2->L2_CF ) + "</CFOP>"				//comeca com 1 ou 5
		cXML += 		"<uCom>" + AllTrim( SL2->L2_UM ) + "</uCom>"
		cXML += 		"<qCom>" + LjConvType( nQuant, 11, 4 ) + "</qCom>"
		cXML += 		"<vUnCom>" + LjconvType( ( nVlrItem + SL2->L2_DESCPRO + nDesconto ) / nQuant, 21, 10 ) + "</vUnCom>"		//c?ulo: vUnCom = vProd / qCom
		cXML += 		"<vProd>" + LjConvType( nVlrItem + SL2->L2_DESCPRO + nDesconto, 13, 2 )+ "</vProd>"

		If Empty( cCodBar)
			cXML +=		'<cEANTrib></cEANTrib>'
		Else
			cXML +=		'<cEANTrib>' + cCodBar + '</cEANTrib>'
		EndIf
	
		cXML += 		"<uTrib>" + AllTrim( SL2->L2_UM ) + "</uTrib>"
		cXML += 		"<qTrib>" + LjConvType( nQuant, 11, 4 ) + "</qTrib>"
		cXML += 		"<vUnTrib>" + LjconvType( ( nVlrItem + SL2->L2_DESCPRO + nDesconto ) / nQuant, 21, 10 ) + "</vUnTrib>"	//calculo: vUnTrib = vTrib / qTrib

		If nValFrete > 0
			cXML += 	"<vFrete>" + LjConvType( nValFrete, 15, 2 ) + "</vFrete>"
		EndIf

		If nValSeguro > 0
			cXML += 	"<vSeg>" + LjConvType( nValSeguro, 15, 2 ) + "</vSeg>"
		EndIf

		//a tag <vDesc> soh deve ser informada quando houver desconto na venda
		If SL2->L2_DESCPRO + nDesconto > 0
			cXML += 	'<vDesc>' + LjConvType( SL2->L2_DESCPRO + nDesconto, 15, 2 ) + '</vDesc>'
		EndIf

		// Adciona na tag <vOutro> o valor do Frete/Seguro/Despesa
		If nAcrescimo > 0
			cXML += 	'<vOutro>' + LjConvType( nAcrescimo, 15, 2 ) + '</vOutro>'
		EndIf

		// valor do item (vProd) compoe o valor total da NF-e (indTot=1)
		cXML += 		"<indTot>1</indTot>"
						
						//I07. Produtos e Servicos / Grupo Diversos
						//<nFCI></nFCI>		*implementacao futura
		
						//J. Produto Especifico
						//Somente um podera ser informado: Veiculo, Medicamentos, Armas, Combustivel:
						// JA. Detalhamento Especifico de Veiculos novos
						// K.  Detalhamento Especifico de Medicamento e de materias-primas farmaceuticas
						// L.  Detalhamento Especifico de Armamentos
						// LA. Detalhamento Especifico de Combustiveis
						// LB. Detalhamento Especifico para Operacao com Papel Imune
						
		/*
			Ponto de Entrada para retornar informa็๕es de um Produto Especifico (Grupo J)
			Deve retornar uma string no formato XML com as tags referente ao grupo informado
			Observa็ใo: somente um grupo especํfico pode ser informado por item
		*/
		If lLJ7099
			cXMLGrupoJ := ExecBlock("LJ7099",.F.,.F.)
			If ValType( cXMLGrupoJ ) == "C"
				cXML += AllTrim(cXMLGrupoJ)
			EndIf
		EndIf
	
		cXML +=		"</prod>"

					//
					//M. Tributos incidentes no Produto ou Servicos
					//
		cXML += 	"<imposto>"

		//Lei 12.741/12 (Lei da Transparencia)
		If lL2TotImp .And. SL2->L2_TOTIMP > 0 //So adiciona tag se valor maior que zero pois tag tambem nao sera criada no totalizador
			cXML += 	"<vTotTrib>" + LjConvType( SL2->L2_TOTIMP, 15, 2 ) + "</vTotTrib>"
			aNFCeW02[14][2][1] += SL2->L2_TOTIMP
		EndIf

		If lImpEntTrb
			aNFCeW02[14][2][2] += SL2->L2_TOTFED
			aNFCeW02[14][2][3] += SL2->L2_TOTEST
			aNFCeW02[14][2][4] += SL2->L2_TOTMUN
		EndIf

		If aItensNFCe[nI][nPosTipo] == "_ICMS"

						//
						//N. ICMS Normal e ST
						//
			cXML +=		"<ICMS>"

			cOrigL2 := SL2->L2_ORIGEM
			If Empty(cOrigL2)
				cOrigL2 := "0"
			EndIf

			cL2ModBc:= SL2->L2_MODBC
			If Empty(cL2ModBc)
				cL2ModBc := "0"
			EndIf

			If cCRT <> "1"	//1 - Simples Nacional

				Do Case
					//Legenda ECF: T - Integral
				Case cSitTribL2 == "00"	//CST = 00
					cXML += "<ICMS00>"
					cXML += 	"<orig>" + cOrigL2 + "</orig>"
					cXML += 	"<CST>" + cSitTribL2 + "</CST>"
					cXML += 	"<modBC>" + cL2ModBc + "</modBC>"
					cXML += 	"<vBC>" + LjConvType( SL2->L2_BASEICM, 15, 2 ) + "</vBC>"
					cXML += 	"<pICMS>" + LjConvType( nAliqICMS, 5, 2 ) + "</pICMS>"
					cXML += 	"<vICMS>" + LjConvType( SL2->L2_VALICM, 15, 2 ) + "</vICMS>"
					If lL2FECP .AND. cMvVerNFCe >= "4.00" .AND. SL2->L2_VALFECP > 0
						cXML += 	"<pFCP>" + LjConvType( SL2->L2_ALQFECP, 5, 2 ) + "</pFCP>"
						cXML += 	"<vFCP>" + LjConvType( SL2->L2_VALFECP, 15, 2 ) + "</vFCP>"//
						aNFCeW02[02][3] += SL2->L2_VALFECP
					EndIf
					cXML += "</ICMS00>"

					//Legenda ECF: T - Reducao BC
				Case cSitTribL2 == "20"	//CST = 20
					cXML += "<ICMS20>"
					cXML += 	"<orig>" + cOrigL2 + "</orig>"
					cXML += 	"<CST>" + cSitTribL2 + "</CST>"
					cXML += 	"<modBC>" + cL2ModBc + "</modBC>"
					cXML += 	"<pRedBC>" + nPRedICM + "</pRedBC>"
					cXML += 	"<vBC>" + LjConvType( SL2->L2_BASEICM, 15, 2 ) + "</vBC>"
					cXML +=		"<pICMS>" + LjConvType( nAliqICMS, 5, 2 ) + "</pICMS>"
					cXML += 	"<vICMS>" + LjConvType( SL2->L2_VALICM, 15, 2 ) + "</vICMS>"
					If lL2FECP .AND. cMvVerNFCe >= "4.00" .AND. SL2->L2_VALFECP > 0
						cXML += "<vBCFCP>" + LjConvType( SL2->L2_BASEICM, 15, 2 ) + "</vBCFCP>"
						cXML += "<pFCP>" + LjConvType( SL2->L2_ALQFECP, 5, 2 ) + "</pFCP>"
						cXML += "<vFCP>" + LjConvType( SL2->L2_VALFECP, 15, 2 ) + "</vFCP>"
						aNFCeW02[02][3] += SL2->L2_VALFECP
					EndIf
								//<!-- opcional -->
					If lDescICM .AND. SL2->L2_DESCICM > 0
						cXML +=	"<vICMSDeson>" + LjConvType( SL2->L2_DESCICM, 15, 2 ) + "</vICMSDeson>"
						cXML +=	"<motDesICMS>" + SL2->L2_MOTDICM + "</motDesICMS>"
					EndIf
					cXML += "</ICMS20>"
					
					//Legenda ECF: I|N - Isento e Nao Tributado
				Case cSitTribL2 $ "40|41"
					cXML += "<ICMS40>"
					cXML += 	"<orig>" + cOrigL2 + "</orig>"
					cXML += 	"<CST>" + cSitTribL2 + "</CST>"
					If lL2FECP .AND. cMvVerNFCe >= "4.00" .AND. SL2->L2_VALFECP > 0
                        cXML += "<vBCFCP>" + LjConvType( SL2->L2_BASEICM, 15, 2 ) + "</vBCFCP>"
                        cXML += "<pFCP>" + LjConvType( SL2->L2_ALQFECP, 5, 2 ) + "</pFCP>"
                        cXML += "<vFCP>" + LjConvType( SL2->L2_VALFECP, 15, 2 ) + "</vFCP>"
                        aNFCeW02[02][3] += SL2->L2_VALFECP
                    EndIf
									//<!-- opcional -->
					If lDescICM .AND. SL2->L2_DESCICM > 0
						cXML +=	"<vICMSDeson>" + LjConvType( SL2->L2_DESCICM, 15, 2 ) + "</vICMSDeson>"
						cXML +=	"<motDesICMS>" + SL2->L2_MOTDICM + "</motDesICMS>"
							
						//Quando hแ Isen็ใo com desonera็ใo de ICMS, a TES deve calcular ICMS para que o valor desonerado seja obtido,
						// mas isso nao significa que os valores de ICMS serao considerados no Livro Fiscal (SFT/SF3)
						aNFCeW02[01] -= SL2->L2_BASEICM
						aNFCeW02[02][1] -= SL2->L2_VALICM
					EndIf
					cXML += "</ICMS40>"

					//CST = 50 nao pode constar na NFC-e
					//Rejeicao N12-30: NFC-e com CST 50-Suspensao

					//CST = 51 nao pode constar na NFC-e
					//Rejeicao N12-40: NFC-e com CST 51-Diferimento
					
					//Legenda ECF: F - ICMS cobrado anteriormente por Substitui็ใo Tributแria
				Case cSitTribL2 == "60"	//CST = 60

					cXML += "<ICMS60>"
					cXML += 	"<orig>" + cOrigL2 + "</orig>"
					cXML += 	"<CST>" + cSitTribL2 + "</CST>"
									//Pode ser omitido quando a legislacao nao exigir a sua informacao
					cXML += 	"<vBCSTRet>" + LjconvType( SL2->L2_BRICMS, 15, 2 ) + "</vBCSTRet>"
					If cMvVerNFCe >= "4.00"
						If lL2FECPST
					    	cXML +=     "<pST>" + LjconvType( nAliqICMS + SL2->L2_ALQFECP, 15, 2 ) + "</pST>"					       
					   	Else
					       	cXML +=     "<pST>" + LjconvType( nAliqICMS, 15, 2 ) + "</pST>"
					   	EndIf
					EndIf
					cXML += 	"<vICMSSTRet>" + LjconvType( SL2->L2_ICMSRET, 15, 2 ) + "</vICMSSTRet>"
					If lL2FECPST .AND. cMvVerNFCe >= "4.00" .AND. SL2->L2_VFECPST > 0
                        // Deve ser informada a alํquota do cแlculo do ICMS-ST, jแ incluso o FCP caso incida sobre a mercadoria                                              
                        cXML +=     "<vBCFCPSTRet>" + LjconvType( SL2->L2_BRICMS , 15, 2 ) + "</vBCFCPSTRet>"
                        cXML +=     "<pFCPSTRet>" + LjconvType( SL2->L2_ALQFCST, 15, 2 ) + "</pFCPSTRet>"
                        cXML +=     "<vFCPSTRet>" + LjconvType( SL2->L2_VFECPST, 15, 2 ) + "</vFCPSTRet>"                                                                                                                        
                        aNFCeW02[04][3] += SL2->L2_VFECPST
                    EndIf
					cXML += "</ICMS60>"
						
					//Para CST = 60, nใo se deve agregar o valor retido a nota fiscal (F4_INCSOL=S),
					// pois o valor jแ foi cobrado antecipadamente. Se precisar agregar, o CST deve ser 10,30,70 ou 90

					//Tamb้m nใo se deve totalizar os valores de <vBC> e <vICMS>
					aNFCeW02[01] -= SL2->L2_BASEICM
					aNFCeW02[02][1] -= SL2->L2_VALICM
					
				Case cSitTribL2 == "90"	//CST = 90
					cXML += "<ICMS90>"
					cXML += 	"<orig>" + cOrigL2 + "</orig>"
					cXML += 	"<CST>" + cSitTribL2 + "</CST>"
									// <!-- opcional -->
					cXML += 	"<modBC>" + cL2ModBc + "</modBC>"
					cXML += 	"<vBC>" + LjConvType( SL2->L2_BASEICM, 15, 2 ) + "</vBC>"
					If lL2PREDIC
						cXML +=	"<pRedBC>" + LjConvType( SL2->L2_PREDIC, 15, 2 ) + "</pRedBC>"
					EndIf									
					cXML += 	"<pICMS>" + LjConvType( nAliqICMS, 5, 2 ) + "</pICMS>"
					cXML += 	"<vICMS>" + LjConvType( SL2->L2_VALICM, 15, 2 ) + "</vICMS>"
					If lL2FECP .AND. cMvVerNFCe >= "4.00" .AND. SL2->L2_VALFECP > 0
						cXML += "<vBCFCP>" + LjConvType( SL2->L2_BASEICM, 15, 2 ) + "</vBCFCP>"
						cXML += "<pFCP>" + LjConvType( SL2->L2_ALQFECP, 5, 2 ) + "</pFCP>"
						cXML += "<vFCP>" + LjConvType( SL2->L2_VALFECP, 15, 2 ) + "</vFCP>"
						aNFCeW02[02][3] += SL2->L2_VALFECP
					EndIf

								//Rejeicao: N12-34 - Grupo de tributa็ใo ICMS90, informando dados do ICMS-ST [nItem:nnn]

								// <!-- opcional -->
					If lDescICM .AND. SL2->L2_DESCICM > 0
						cXML +=	"<vICMSDeson>" + LjConvType( SL2->L2_DESCICM, 15, 2 ) + "</vICMSDeson>"
						cXML +=	"<motDesICMS>" + SL2->L2_MOTDICM + "</motDesICMS>"
					EndIf
					cXML += "</ICMS90>"

						/* Rejeicao N12-60: NFC-e com repasse de ICMS-ST retido anteriormente em opera็ใo interestadual 
						com repasse pelo Substituto Tributแrio (tag:ICMS/ICMSST) */	

				End Case
				
			Else

				Do Case
				//Rejei็ใo N12a-20: Item com CSOSN indevido				
				Case SF4->F4_CSOSN $ "102|103|300|400"	//CST = 102, 103, 300 ou 400
					cXML += "<ICMSSN102>"
					cXML += 	"<orig>" + cOrigL2 + "</orig>"
					cXML += 	"<CSOSN>" + SF4->F4_CSOSN + "</CSOSN>"
					cXML += "</ICMSSN102>"
					
				Case SF4->F4_CSOSN == "500"	//CST = 500
					cXML += "<ICMSSN500>"
					cXML += 	"<orig>" + cOrigL2 + "</orig>"
					cXML += 	"<CSOSN>" + SF4->F4_CSOSN + "</CSOSN>"
								//O valor pode ser omitido quando a legislacao nao exigir a sua informacao
					cXML += 	"<vBCSTRet>" + LjConvType( SL2->L2_BRICMS, 15, 2 ) + "</vBCSTRet>"
					If cMvVerNFCe >= "4.00"
						If lL2FECPST
                        	cXML +=     "<pST>" + LjconvType( nAliqICMS + SL2->L2_ALQFECP, 15, 2 ) + "</pST>"                           
                       	Else
                           	cXML +=     "<pST>" + LjconvType( nAliqICMS, 15, 2 ) + "</pST>"
                       	EndIf
					EndIf
					cXML += 	"<vICMSSTRet>" + LjConvType( SL2->L2_ICMSRET, 15, 2 ) + "</vICMSSTRet>"
					If lL2FECPST .AND. cMvVerNFCe >= "4.00" .AND. SL2->L2_VFECPST > 0
                        // Deve ser informada a alํquota do cแlculo do ICMS-ST, jแ incluso o FCP caso incida sobre a mercadoria                                                                                                                                                                                             
                        cXML +=     "<vBCFCPSTRet>" + LjconvType( SL2->L2_BRICMS , 15, 2 ) + "</vBCFCPSTRet>"
                        cXML +=     "<pFCPSTRet>" + LjconvType( SL2->L2_ALQFCST, 15, 2 ) + "</pFCPSTRet>"
                        cXML +=     "<vFCPSTRet>" + LjconvType( SL2->L2_VFECPST, 15, 2 ) + "</vFCPSTRet>"                         
                        aNFCeW02[04][3] += SL2->L2_VFECPST                                                                                               
                    EndIf
					cXML += "</ICMSSN500>"
						
					//Para CSOSN = 500, nใo se deve agregar o valor retido a nota fiscal (F4_INCSOL=S),
					// pois o valor jแ foi cobrado antecipadamente. Se precisar agregar, o CST deve ser 10,30,70 ou 90

					//Tamb้m nใo se deve totalizar os valores de <vBC> e <vICMS>
					aNFCeW02[01] -= SL2->L2_BASEICM
					aNFCeW02[02][1] -= SL2->L2_VALICM
		
				Case SF4->F4_CSOSN == "900"	//CST = 900
					cXML += "<ICMSSN900>"
					cXML += 	"<orig>" + cOrigL2 + "<orig>"
					cXML += 	"<CSOSN>" + SF4->F4_CSOSN + "<CSOSN>"
								//<!-- opcional -->
					cXML += 	"<modBC>" + cL2ModBc + "<modBC>"
					cXML += 	"<vBC>" + LjConvType( SL2->L2_BASEICM, 15, 2 ) + "<vBC>"
					cXML += 	"<pRedBC>" + nPRedICM + "<pRedBC>"
					cXML += 	"<pICMS>" + LjConvType( nAliqICMS, 5, 2 ) + "<pICMS>"
					cXML += 	"<vICMS>" + LjConvType( SL2->L2_VALICM, 15, 2 ) + "<vICMS>"
								//<!-- opcional -->

					//Rejei็ใo N12-34: Grupo de tributa็ใo ICMS900, informando dados do ICMS-ST

					//			 <!-- opcional -->
					//cXML := 	"<pCredSN><pCredSN>"
					//cXML := 	"<vCredICMSSN><vCredICMSSN>"
					cXML += "<ICMSSN900>"
				EndCase

			EndIf

			cXML +=			"</ICMS>"

						// O. IPI
						// Rejeicao 01-10: NFC-e com grupo do IPI

						// P. II
						// Rejeicao P10-10: NFC-e com grupo do II

						// Q. PIS

						// R. PIS ST
						// Rejeicao R01-10: NFC-e com grupo do PIS-ST

						// S. COFINS

						// T. COFINS ST
						// Rejeicao T01-10: NFC-e com grupo da COFINS-ST

		Else
			// Tratamento para o  Codigo do ISS, pois ha situacoes que a informacao ja vem formatada (NN.NN)
			cCodISS := ""
			cStrAux := AllTrim( SL2->L2_CODISS )
			For nX := 1 to Len( cStrAux )
				If IsDigit( SubStr(cStrAux, nX, 1) )
					cCodISS += SubStr(cStrAux, nX, 1)
				EndIf
			Next
			cCodISS := SubStr(cCodISS, 1, 2) + "." + SubStr(cCodISS, 3, 2)
						// U. ISSQN
			cXML +=		"<ISSQN>"
			cXML +=			"<vBC>" + LjConvType(SL2->L2_BASEISS, 15, 2) + "</vBC>"
			cXML +=			"<vAliq>" + LjConvType(SL2->L2_ALIQISS, 5, 2)+ "</vAliq>"
			cXML +=			"<vISSQN>" + LjConvType(SL2->L2_VALISS, 15, 2) + "</vISSQN>"
			cXML +=			"<cMunFG>" + AllTrim(SM0->M0_CODMUN) + "</cMunFG>"
			cXML +=				"<cListServ>" + cCodISS + "</cListServ>"
			cXML +=			"<indISS>" + SF4->F4_ISSST + "</indISS>"
			If lL2CNAE .AND. !Empty(SL2->L2_CNAE)
				cXML +=		"<cServico>" + AllTrim(Transform(SL2->L2_CNAE, "@R XXXX-X/XX")) + "</cServico>"
			EndIf
			cXML +=			"<indIncentivo>" + AllTrim( SuperGetMV("MV_INCEFIS",,"1") )+ "</indIncentivo>"
			cXML +=		"</ISSQN>"

			/* totalizadores para ISSQN */
			aNFCeW17[01] += nVlrItem + nDesconto + SL2->L2_DESCPRO
			aNFCeW17[02] += SL2->L2_BASEISS
			aNFCeW17[03] += SL2->L2_VALISS

		EndIf

		cXML +=		"</imposto>"
	
					// UA. Tributos Devolvidos (para o item da NFC-e)
	
					// V - Informacoes adicionais (para o item da NFC-e)
					//<infAdProd></infAdProd>
	
		cXML +=	"</det>"
	Next
	
	//retiramos os acentos e codificamos o XML conforme as normas do UTF-8
	If ExistFunc("LjRmvChEs")
		cXML := LjRmvChEs(cXML)
	Else
		cXML :=  RmvChrEsp(cXML)
	EndIf
	cXML := EnCodeUTF8(cXML)

	RestArea(aAreaSF4)

Return cXML


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |LjNFCeTot บ Autor	ณVarejo				 บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณAlimenta o bloco "W. Total da NFC-e"	do XML que sera		  บฑฑ 
ฑฑบ			 | transmitido ao SEFAZ. *Totais referentes a ISSQN serao 	  บฑฑ 
ฑฑบ			 | implementados futuramente.	  							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณcXML - XML com o bloco W do layout 3.10 (NT2013.005 v1.03)  บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjNFCeTot()

	Local cXML			:= ""
	Local cMvVerNFCe	:= ""
	Local aGetMvTSS		:= {}
	
	//Obtemos a versao da NFC-e do TSS
	aGetMvTSS := LjGetMVTSS("MV_VERNFCE")
	If aGetMvTSS[1]
		cMvVerNFCe := AllTrim( aGetMvTSS[2] )
	EndIf

	cXML +=	"<total>"
	cXML += 	"<ICMSTot>"
	cXML += 		"<vBC>" + LjConvType(aNFCeW02[01], 15, 2 ) + "</vBC>"
	cXML += 		"<vICMS>" + LjConvType(aNFCeW02[02][1], 15, 2) + "</vICMS>"
	cXML += 		"<vICMSDeson>" + LjConvType(aNFCeW02[02][2], 15, 2) + "</vICMSDeson>"
	If cMvVerNFCe >= "4.00"		
		cXML +=		"<vFCP>" + LjConvType(aNFCeW02[02][3], 15, 2) + "</vFCP>"				
	EndIf
	cXML += 		"<vBCST>" + LjConvType(aNFCeW02[03], 15, 2) + "</vBCST>"
	cXML += 		"<vST>" + LjConvType(aNFCeW02[04][1], 15, 2) + "</vST>"
	If cMvVerNFCe >= "4.00"
		//Somente para Substituicao Tributaria
		cXML +=		"<vFCPST>0</vFCPST>"		
		cXML +=     "<vFCPSTRet>" + LjConvType(aNFCeW02[04][3], 15, 2) + "</vFCPSTRet>"  	
	EndIf
	cXML += 		"<vProd>" + LjConvType(aNFCeW02[05], 15, 2) + "</vProd>"
	cXML += 		"<vFrete>" + LjConvType(aNFCeW02[06], 15, 2) + "</vFrete>"
	cXML += 		"<vSeg>" + LjConvType(aNFCeW02[07], 15, 2) + "</vSeg>"
	cXML += 		"<vDesc>" + LjConvType( (aNFCeW02[08][1] + aNFCeW02[08][2]), 15, 2 ) + "</vDesc>"
	cXML += 		"<vII>0</vII>"
	cXML += 		"<vIPI>0</vIPI>"
	If cMvVerNFCe >= "4.00"
		//Somente para finNFe=4 (Devolucao)	
		cXML +=			"<vIPIDevol>0</vIPIDevol>"	
	EndIf
	cXML += 		"<vPIS>0</vPIS>"
	cXML += 		"<vCOFINS>0</vCOFINS>"
	cXML += 		"<vOutro>" + LjConvType( aNFCeW02[13], 15, 2) + "</vOutro>"
	cXML += 		"<vNF>" + LjConvType( aNFCeW02[14][1], 15, 2) + "</vNF>"
	If aNFCeW02[14][2][1] > 0
		cXML += 	"<vTotTrib>" + LjConvType( aNFCeW02[14][2][1], 15, 2) + "</vTotTrib>"
	EndIf
	cXML += 	"</ICMSTot>"

	// verifica se algum produto possui ISSQN (totalizador do vServ)
	If aNFCeW17[01] > 0
		cXML +=	"<ISSQNtot>
		cXML +=		"<vServ>" + LjConvType( aNFCeW17[01], 15, 2 ) + "</vServ>"
		cXML +=		"<vBC>" + LjConvType( aNFCeW17[02], 15, 2 ) + "</vBC>"
		cXML +=		"<vISS>" + LjConvType( aNFCeW17[03], 15, 2 ) + "</vISS>"
		cXML +=		"<dCompet>" + SubStr( FWTimeStamp(5, SL1->L1_EMISNF), 1, 10 ) + "</dCompet>"
		cXML +=	"</ISSQNtot>"
	EndIf

	/*
					//W02. Total da NF-e / Retencao de Tributos
	cXML	+= 		"<retTrib>"	//facultativo
	cXML	+= 			"<vRetPIS>vRetPIS</vRetPIS>"
	cXML	+= 			"<vRetCOFINS>vRetCOFINS</vRetCOFINS>"
	cXML	+= 			"<vRetCSLL>vRetCSLL</vRetCSLL>"
	cXML	+= 			"<vBCIRRF>vBCIRRF</vBCIRRF>"
	cXML	+= 			"<vIRRF>vIRRF</vIRRF>"
	cXML	+= 			"<vBCRetPrev>vBCRetPrev</vBCRetPrev>"
	cXML	+= 			"<vRetPrev>vRetPrev</vRetPrev>"
	cXML	+= 		"</retTrib>"				
	*/

	cXML +=	"</total>"

Return cXML


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |LjNFCeTra บ Autor	ณVarejo				 บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Alimenta o bloco "X. Informacoes do Transporte da NFC-e"	doบฑฑ
ฑฑบ			 |	XML que sera transmitido ao SEFAZ. *Entrega a Domicilio	  บฑฑ
ฑฑบ			 |	nao implementada.				  						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณcXML - XML com o bloco X do layout 3.10 (NT2013.005 v1.03)  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjNFCeTra()
	
	Local cXML		:= ""
	Local cTpFrete	:= ""
	Local cModFrete	:= ""
	Local cMvVerNFCe:= ""
	Local aGetMvTSS	:= {}
	
	//Obtemos a versao da NFC-e do TSS
	aGetMvTSS := LjGetMVTSS("MV_VERNFCE")
	If aGetMvTSS[1]
		cMvVerNFCe := AllTrim(aGetMvTSS[2])
	EndIf
	
	// Obtemos o Tipo do Frete
	cTpFrete := LjTpFrete( SL1->L1_TPFRET )

	// Obtemos a Modalidade do Frete
	If cMvVerNFCe >= "4.00"
		If cTpFrete == "C"
			cModFrete := "3"	//3=Por conta do remetente
		ElseIf cTpFrete == "F"
			cModFrete := "4"	//4=Por conta do destinatแrio
		Else
			cModFrete := "9"	//9=Sem Ocorrencia de Transporte
		EndIf
	Else
		If cTpFrete $ "C|F"
			cModFrete := "1"	//1=Por conta do destinatแrio/remetente
		Else
			cModFrete := "9"	//9=Sem frete
		EndIf
	EndIf

	cXML +=	"<transp>"
	
	/*
	Modalidade do Frete:
	0=Por conta do emitente / 1=Por conta do destinatแrio/remetente / 2=Por conta de terceiros / 9=Sem frete
	*/
	cXML += 	"<modFrete>" + cModFrete + "</modFrete>"

	If cModFrete == "1"
		cXML += "<transporta>"
		/* Todas as tags dentro do grupo <transporta> sao opcionais
		cXML += 	"<CNPJ>CNPJ</CNPJ>"
		cXML += 	"<xNome>xNome</xNome>"
		cXML += 	"<IE>IE</IE>"
		cXML += 	"<xEnder>xEnder</xEnder>"
		cXML += 	"<xMun>xMun</xMun>"
		cXML += 	"<UF>AC</UF>"
		*/
		cXML += "</transporta>"
	EndIf
	
	/*
	//Rejeicao X11-10: NFC-e com dados de Retencao do ICMS no Transporte (tag:retTransp)
	cXML := "	<retTransp>	//facultativo
	cXML := "		<vServ>vServ</vServ>
	cXML := "		<vBCRet>vBCRet</vBCRet>
	cXML := "		<pICMSRet>pICMSRet</pICMSRet>
	cXML := "		<vICMSRet>vICMSRet</vICMSRet>
	cXML := "		<CFOP>5351</CFOP>
	cXML := "		<cMunFG>cMunFG</cMunFG>
	cXML := "	</retTransp>

				<--
	cXML := "	<vol>
	cXML := "		<qVol>qVol</qVol>
	cXML := "		<esp>esp</esp>
	cXML := "		<marca>marca</marca>
	cXML := "		<nVol>nVol</nVol>
	cXML := "		<pesoL>pesoL</pesoL>
	cXML := "		<pesoB>pesoB</pesoB>
	cXML := "		<lacres>
	cXML := "			<nLacre>nLacre</nLacre>
	cXML := "		</lacres>
	cXML := "	</vol>
				-->
	*/

	cXML += "</transp>"

Return cXML



//Y. Dados da Cobran็a


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |LjNFCePag บ Autor	ณVarejo				 บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Alimenta o bloco "YA. Formas de Pagamento" do XML que sera บฑฑ
ฑฑบ			 |	transmitido ao SEFAZ									  บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณcXML - XML com o bloco YA do layout 3.10 (NT2013.005 v1.03) บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjNFCePag()
		
Local cXML		:= ""
Local cFormaCod	:= ""	//codigo da Forma de Pagamento, segundo os padroes da NFC-e
Local cL4Forma	:= ""	//valor do campo L4_FORMA sem espa็os
Local nX		:= 0	//contador
Local aFormas	:= {}	//array com os dados da Forma de Pagamento (Codigo, Simbolo e Descricao)
Local aFormasPag:= {}	//array com o codigo da Forma de Pagamento e seu respectivo valor
Local aAreaSL4	:= {}	//armazena a area da SL4
Local aCard		:= {}
Local lTagCard	:= .F.	//indica se envia a tag <card> para formas de pagamento CC/CD
Local lPOS		:= Iif(ExistFunc("STFIsPOS"), STFIsPOS(), .F.)	//indica se eh TOTVS PDV
Local nFatorF	:= 1	//fator Fiscal
Local lMobile 	:= STFGetCfg("lMobile", .F.)					//valida versao mobile
Local aRecSL4	:= {} //Array dos Registros SL4 processados
Local nPosSL4	:= 0 //Posicao do array SL4
Local nSumPay	:= 0
Local cNumOut 	:= ""
Local cAdmFin 	:= ""
Local nValPag	:= 0
Local nSum_vPag	:= 0
Local n_vTroco	:= 0
Local cMvVerNFCe:= ""
Local aGetMvTSS	:= {}
Local lUsaTroco     := SuperGetMV("MV_LJTROCO",, .F.) //Verifica tratamento de troco
Local nLjTrDin      := SuperGetMV("MV_LJTRDIN",, 0) //Determina se utiliza troco para diferentes formas de pagamento
Local lAbatTroco    := .T.
Local nL4Valor      := 0

lMobile := IIF(lMobile == Nil, IIF(STFGetCfg("lMobile", .F.) == Nil,.F.,STFGetCfg("lMobile", .F.)),lMobile)
	
//Obtemos a versao da NFC-e do TSS
aGetMvTSS := LjGetMVTSS("MV_VERNFCE")
If aGetMvTSS[1]
	cMvVerNFCe := AllTrim(aGetMvTSS[2])
EndIf

lTagCard := LjAnalisaLeg(68)[1] .OR. SuperGetMV("MV_NFCEGC",,.F.)

//Vetor multidimensional, onde cada posicao possui tres elementos:
//[1] Codigo da Forma Pgto [2] Simbolo Forma Pgto [3] Descricao Forma de Pgto
aFormas := LjSX5FPgto(cMvVerNFCe)
	
/*Pega o fator nใo fiscal para proporcionalizar os valores*/
nFatorF := LJFatorFis( (aTotNaoFis[1] + aTotNaoFis[2] + aTotNaoFis[3] + SL1->L1_FRETE), (SL1->L1_VLRLIQ) )

LjGrvLog(SL1->L1_NUM,"Monta a Tag Pagamento - Filial",cFilAnt)
					
aAreaSL4 := SL4->( GetArea() )
SL4->( DbSetOrder( 1 ) )

//Verifica se houve utiliza็ใo de NCC (05-Cr้dito Loja)
If SL1->L1_CREDITO > 0
	aAdd( aFormasPag, {"CR",SL1->L1_CREDITO, Nil} )
EndIf

If SL4->( DbSeek( xFilial( "SL4" ) + SL1->L1_NUM ) )
	While SL4->( !EoF() ) .AND. SL4->L4_FILIAL + SL4->L4_NUM == SL1->L1_FILIAL + SL1->L1_NUM .AND. Empty( SL4->L4_ORIGEM )		
		If lMobile
			//Se for mobile, verifica se o registro SL4 nใo foi processado anteriomente
			nPosSL4 := aScan(aRecSL4, { |r| r == SL4->(Recno()) })//Posicao do array SL4
			If nPosSL4 > 0			
				LjGrvLog(SL1->L1_NUM, "Pagamento ignorado pois jแ foi processado "+ SL4->L4_FORMA + " Id " + SL4->L4_FORMAID+ " valor " + cValToChar(SL4->L4_VALOR), SL4->(Recno()) )
				SL4->( DbSkip() )
				Loop			
			Else
				Aadd(aRecSL4, SL4->(Recno()))
			EndIf			
		EndIf
						
		If SL4->L4_VALOR > 0
			cL4Forma := AllTrim(SL4->L4_FORMA)
			nL4Valor := SL4->L4_VALOR
			
			If cMvVerNFCe >= "4.00"
                If nModulo == 23 .And. lUsaTroco .And. nLjTrDin <> 0 
                    n_vTroco += SL4->L4_TROCO
                    nL4Valor += SL4->L4_TROCO 
                EndIf
            EndIf

			//se for utilizar a tag <card>, aglutinamos o valor da forma de pagamento por transa็ใo
			If cL4Forma $ "CC|CD"
				If lTagCard
					nPos := aScan(aFormasPag, {|x| x[1] == cL4Forma .AND. x[4] == SL4->L4_FORMAID})
				Else
					nPos := aScan(aFormasPag, {|x| x[1] == cL4Forma})
				EndIf
				
				If nPos > 0
					aFormasPag[nPos][2] += nL4Valor
				Else
					aAdd( aFormasPag, {cL4Forma, nL4Valor, SL4->L4_ADMINIS, SL4->L4_FORMAID} )
				EndIf
			Else
				nPos := aScan( aFormasPag, {|x| x[1] == cL4Forma} )
				If nPos > 0
					aFormasPag[nPos][2] += nL4Valor
				Else
					aAdd( aFormasPag, {cL4Forma, nL4Valor, Nil, Nil} )
				EndIf
			EndIf
		EndIf
		
		SL4->( DbSkip() )		
	EndDo
EndIf
		
//
//Tratamento para abater o TROCO
//
If cMvVerNFCe == "3.10" .Or. cMvVerNFCe >= "4.00"
	If SL1->L1_TROCO1 > 0
		n_vTroco := SL1->L1_TROCO1

		//ordenamos em ordem crescente, baseado no c๓digo da forma de pagamento da NFC-e
		aSort( aFormasPag, Nil, Nil, {|x,y| x[1] < y[1]} )
		
		lAbatTroco := cMvVerNFCe == "3.10" .Or. (cMvVerNFCe >= "4.00" .And. !lUsaTroco)

		While n_vTroco > 0 .And. lAbatTroco
			//priorizamos o abatimento na forma de pagamento R$, jแ que o troco ้ dessa mesma forma
			nPos := aScan( aFormasPag, {|x| x[1] == "R$" .AND. x[2] > 0} )
			If nPos == 0
				//se nใo houver pagamento em R$ (e nao for "CR", pois o aFormasPag jแ vem com o valor correto), abatemos o troco de outra forma de pagamento
				nPos := aScan( aFormasPag, {|x| x[1] <> "CR" .AND. x[2] >= n_vTroco} )
			EndIf

			If nPos > 0
				aFormasPag[nPos][2] -= n_vTroco

				//se o valor da forma de pagamento for negativo, significa que hแ valor de troco
				If aFormasPag[nPos][2] < 0
					n_vTroco := aFormasPag[nPos][2] * -1
				Else
					n_vTroco -= n_vTroco
				EndIf				
			Else
				Exit
			EndIf
		EndDo
	EndIf
EndIf
		
LjGrvLog(SL1->L1_NUM,"Monta a Tag Pagamento - aNFCeW02",aNFCeW02)
	
// Caso tenha venda nใo fiscal
If (aTotNaoFis[1] + aTotNaoFis[2] + aTotNaoFis[3]) > 0 
	// Calcula o fator fiscal de cada forma de pagamento
	For nX := 1 To Len(aFormasPag)
		aFormasPag[nX][2]	:= (aFormasPag[nX][2] * nFatorF)
	Next nX
EndIf
		
/*
Protecao, para caso o pagamento vier diferente do valor da nota ajustar.
Ajusta o valor proporcionalizado na condi็ใo de pagamento em $
Necessario para evitar diferen็a de 0,01 centavos em determinadas situa็๕es
*/
IF cMvVerNFCe == "3.10"
	If ValType(aNFCeW02) == "A" .AND. Len(aNFCeW02) > 13 .AND. ValType(aNFCeW02[14][1]) == "N"
		aEval( aFormasPag, {|x| nSum_vPag+=Round(x[2],2) } )
		If nSum_vPag <> aNFCeW02[14][1]
			LjGrvLog(SL1->L1_NUM,"Tag Pagamento diferente",nSum_vPag)
			nPos := aScan(aFormasPag, { |x| x[1] == "R$"} )
			If nPos > 0
				aFormasPag[nPos][2] += (aNFCeW02[14][1] - nSum_vPag)
			EndIf
		EndIf
	EndIf
EndIf
		
LjGrvLog(SL1->L1_NUM,"Monta a Tag Pagamento - aFormasPag",aFormasPag)
//
//YA. Formas de Pagamento
//
If cMvVerNFCe >= "4.00"
	cXML +=	'<pag>'
EndIf
		
For nX := 1 To Len(aFormasPag)
	//Pesquisa a sigla da forma de pagto para achar o respectivo c๓digo
	nPos := aScan( aFormas, {|x| x[2] == aFormasPag[nX][1]} )
	If nPos > 0
		cFormaCod := aFormas[nPos][1]
	Else
		cFormaCod := "99"
	EndIf
		
	If aFormasPag[nX][2] > 0
		// totalizamos o valor da tag <vPag>
		nSum_vPag += aFormasPag[nX][2]

		If cMvVerNFCe >= "4.00"
			cXML +=	'<detPag>'
		Else
			cXML +=	'<pag>'
		EndIf

		cXML +=			'<tPag>' + cFormaCod + '</tPag>'
		cXML +=			'<vPag>' + LjConvType( aFormasPag[nX][2], 15, 2 ) + '</vPag>'
										
		If aFormasPag[nX][1] $ "CC|CD" .AND. lTagCard
			aCard := LjNFCeCard( aFormasPag[nX][1], aFormasPag[nX][3], aFormasPag[nX][4] )
			If Len(aCard) == 4
				cXML+=	'<card>'
				
				If aCard[1] == "1"
					cXML+=	'<tpIntegra>'+aCard[1]+'</tpIntegra>'
					cXML+=	'<CNPJ>' + aCard[2] + '</CNPJ>'
					cXML+=	'<tBand>' + aCard[3] + '</tBand>'
					cXML+=	'<cAut>' + aCard[4] + '</cAut>'
				Else
					cXML+=	'<tpIntegra>'+aCard[1]+'</tpIntegra>'
					cXML+=	'<tBand>' + aCard[3] + '</tBand>'
				EndIf
				cXML+=	'</card>'
			EndIf
		EndIf
				
		If cMvVerNFCe >= "4.00"
			cXML +=	'</detPag>'
		Else
			cXML +=	'</pag>'
		EndIf
	EndIf
Next nX
		
//Tratamento troco
If cMvVerNFCe >= "4.00"	
	If n_vTroco > 0
		cXML+=	'<vTroco>' + LjConvType( n_vTroco, 15, 2 ) + '</vTroco>'
	EndIf
	cXML +=	'</pag>'
EndIf
    	
LjGrvLog( SL1->L1_NUM, "XML da Tag Pagamento Montado", cXML )
    	
RestArea(aAreaSL4)

Return cXML

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |LjConvUTC บ Autor	ณVarejo				 บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณConverte para formato UTC (AAAA-MM-DDThh:mm:ssTZD)		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   |LjConvUTC( ExpD1, ExpC1 )									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpD1 - Data no formato AAAAMMDD							  บฑฑ 
ฑฑบ			 ณExpC1 - Hora no formato hh:mm:ss							  บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณcRetCodBar - codigo de barras tratado						  บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjConvUTC( dData, cHora )

	Local cUTC		:= ""	//data no padrao UTC
	Local cUFEmit	:= iIf( !lEndFis, SM0->M0_ESTCOB, SM0->M0_ESTENT )
	Local cTZD		:= SuperGetMV( "MV_NFCEUTC",, SubStr(FwGMTByUF(cUFEmit), 1, 6) )

	Default dData	:= DDATABASE
	Default cHora	:= Time()

	//Para a transmissใo da NFC-e, o horario informado deve ter hh:mm:ss
	If Len(cHora) == 5
		cHora := cHora + ":00"
	EndIf

	//Formacao da data no formato UTC (AAAA-MM-DDThh:mm:ssTZD)
	cUTC := SubStr( DtoS( dData ), 1, 4 ) + '-' +;	//AAAA
	SubStr( DtoS( dData ), 5, 2 ) + '-' 		+;	//MM
	SubStr( DtoS( dData ), 7, 2 )				+ ;	//DD
	'T' 										+ ;
	cHora										+ ;	//hh:mm:ss
	cTZD											//TZD

Return cUTC

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |CodBarGTINบ Autor	ณVarejo				 บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณValida e trata o codigo barras utilizado, ja que o SEFAZ 	  บฑฑ
ฑฑบ			 | pode rejeitar uma nota se o codigo de barras for invalido. บฑฑ
ฑฑบ			 | *A validacao do codigo de barras sera implementada 		  บฑฑ
ฑฑบ			 | futuramente, pois existem os tipos GTIN 8, 12, 13 ou 14	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   |CodBarGTIN( cCodBar )										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcCodBar - codigo de barras								  บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณcRetCodBar - codigo de barras tratado						  บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LjVldGTIN(cCodBar)

	Local nTmCodBar	:= 0	//tamanho do codigo de barras
	Local nI		:= 0	//contador do for
	Local nIAux		:= 0
	Local cValAux	:= ""	//valor de cada digito do codigo de barra em Caracter
	Local nVal		:= 0	//valor de cada digito do codigo de barra
	Local nTotal	:= 0	//soma total dos digitos do codigo de barra
	Local nDigVerAux:= 0	//valor do ultimo digito que foi obtido
	Local cDigVerAux:= ""	//valor do digito verificador que foi obtido em Caracter
	Local cDigVer	:= ""	//ultimo digito do codigo de barras (verificador)
	Local lRet		:= .T.	//retorna se o codigo de barra eh valido ou nao

	Default cCodBar	:= ""

	cCodBar := AllTrim( cCodBar )
	nTmCodBar := Len( cCodBar )

	If nTmCodBar == 8 .OR. nTmCodBar = 13 .OR. nTmCodBar = 12 .OR. nTmCodBar = 14

	//retorna o ultimo digito do codigo de barras (verificador)
		cDigVer := Right(cCodBar, 1)
		If !IsDigit(cDigVer)
			lRet := .F.
		ElseIf cCodBar = Replicate( "0", nTmCodBar )
			lRet := .F.
		EndIf
	
		If lRet

		//retorna o codigo de barras, exceto o ultimo digito (verificador)
			nTmCodBar := nTmCodBar-1
			cCodBar := SubStr(cCodBar, 1, nTmCodBar)

			For nI := nTmCodBar to 1 Step -1
		
				nIAux++

			//verifica se valor numerico
				cValAux := SubStr( cCodBar, nI, 1 )
			
				If IsDigit(cValAux)
					nVal := Val( cValAux )
				Else
					lRet := .F.
					Exit
				EndIf
			
			// se o contador for PAR, multiplicamos por 1 e somamos ao total
				If (nIAux % 2) == 0
					nTotal += nVal
			// se o contador for IMPAR, multiplicamos por 3 e somamos ao total
				Else
					nTotal += (nVal*3)
				EndIf

			Next nI

		// - Para obter o Digito Verificador -

		//dividimos o total por 10 e utilizamos a SOBRA para subtrair de 10
			nDigVerAux := ( 10 - (nTotal % 10) )

		//se o resultado for maior que 9, o digito atribuido sera 0
			If nDigVerAux > 9
				nDigVerAux := 0
			EndIf
		
		//verifica se o digito verificador ORIGINAL ้ igual ao obtido
			cDigVerAux := cValToChar(nDigVerAux)
			If cDigVerAux <> cDigVer
				lRet := .F.
			EndIf

		EndIf

	Else
		lRet := .F.
	EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLjSetICMSTบAutor  ณVarejo				 บ Data ณ  16/04/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณAlimenta o vetor estatico criado nesse fonte, com os		  บฑฑ
ฑฑบ			 | dados retornados da MATXFIS (LOJA701C)					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณLjSetICMST( ExpA1 )										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaAuxICMSST												  บฑฑ
ฑฑบ			 ณ aICMSST[][1] Numero do item								  บฑฑ
ฑฑบ			 ณ aICMSST[][2] % da margem de valor Adicionado do ICMS ST	  บฑฑ
ฑฑบ			 ณ aICMSST[][3] % da Reducao de BC do ICMS ST				  บฑฑ
ฑฑบ			 ณ aICMSST[][4] $ da BC do ICMS ST							  บฑฑ
ฑฑบ			 ณ aICMSST[][5] % do imposto do ICMS ST					  	  บฑฑ
ฑฑบ			 ณ aICMSST[][6] $ do ICMS ST							  	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJA701C		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LjSetICMST(aAuxICMSST, nOperacao)
	
Local nPos := 0

Default aAuxICMSST	:= {}
Default nOperacao	:= 0	//0-adicionar 1-alterar ou excluir

If nOperacao == 0	// adicao
	Aadd( aICMSST, aClone(aAuxICMSST) )
Else
	If len(aAuxICMSST) > 0	// alteracao ou delecao
		nPos := Ascan( aICMSST, {|x| x[1] == aAuxICMSST[1]} )
		If nPos > 0
			aICMSST[nPos][2] := aClone( aAuxICMSST[2] )
		EndIf
	Else
		aICMSST		:= {}
	EndIf	
EndIf

//eliminamos o array da memoria
aSize( aAuxICMSST, 0 )
aAuxICMSST := Nil

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLjNFCeSetObj   บAutor  ณVarejo         บ Data ณ  01/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณCriar/Adiciona o objeto de grupos da NFC-e no objeto de NFCEบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณoGrp - Grupo a ser adcionado no objeto de NFCE              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FRTA271G		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LjNFCeSetObj(oGrp)

	LjNFCENew() //Instancia o objeto static 'oLjNFCe' da NFC-e

	oLjNFCe:AddGrupo(oGrp) //Adiciona o grupo no objeto de NFC-e

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLjNFCENew    บAutor  ณVarejo           บ Data ณ  01/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณAlimenta objeto de NFCE utilizado para a impressใo e        บฑฑ
ฑฑบ			 |emissใo da NFC-e                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjNFCENew()

	If oLjNFCe == NIL
		oLjNFCe := LJNFCE():New()
	EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLjNFCeSetObj   บAutor  ณVarejo         บ Data ณ  01/08/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณResponsavel por limpar o objeto da NFC-e                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณoGrp - Grupo a ser adcionado no objeto de NFCE              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FRTA271G		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LjNFCeFree()

	If oLjNFCe <> Nil
		FreeObj(oLjNFCe)
		oLjNFCe := Nil
	EndIf

	If oXML <> Nil
		FreeObj(oXML)
		oXML := Nil
	EndIf

Return Nil


//-------------------------------------------------
/*/{Protheus.doc} LjTotNaoFi
Totaliza os valores dos itens nใo-fiscais, para que seja feita a proporcionaliza็ใo das formas de pagamento
@param aSeek	array de duas posi็๕es [1]-indica se serแ necessแrio posicionar no item [2]-indice 1 da SL2
@author Varejo
@version P11.8
@since   12/08/2014
@obs Atualmente s๓ ้ utilizado no SIGALOJA, pois o SIGAFRT jแ faz a proporcionaliza็ใo
@return  Nil
/*/
//-------------------------------------------------
Static Function LjTotNaoFi(aSeek, lItemGE, lItemServ)

	Local aArea		:= {}
	Local aSL2Area	:= {}
	Local nTmVlrItem:= 0
	Local cVlrItem	:= ""

	Default aSeek	:= {.F., {}}
	Default lItemGE := .F.
	Default lItemServ := Nil

	If Type("nDecimais") == "U"
		nDecimais := MsDecimais(1)
	EndIf
		
	If lItemServ == Nil
		lItemServ := IIf(ExistFunc("LjIsTesISS"), LjIsTesISS(SL1->L1_NUM,SL2->L2_TES), SL2->L2_VALISS > 0)
	EndIf

	//Usamos a fun็ใo GetSX3Cache ao inv้s de TamSX3, pois ela armazena o retorno em cache,
	//podendo ser chamada n vezes sem comprometer a performance
	nTmVlrItem:= GetSX3Cache("L2_VLRITEM", "X3_TAMANHO")

	If aSeek[1]
		aArea	:= GetArea()
		aSL2Area:= SL2->( GetArea() )

		DbSelectArea("SL2")
		SL2->( DbSetOrder(1) )	//L2_FILIAL + L2_NUM + L2_ITEM + L2_ITEM
		SL2->( DbSeek(aSeek[2][1] + aSeek[2][2] + aSeek[2][3] + aSeek[2][4]) )
	EndIf

	// SE FOR ITEM ENTREGA NAO FISCAL  
	If !Empty(SL2->L2_RESERVA) .AND. !(SL2->L2_ENTREGA == "2" .OR. EMPTY(SL2->L2_ENTREGA))
		aTotNaoFis[1] += a410Arred(SL2->L2_PRCTAB * SL2->L2_QUANT, "L2_VLRITEM") - SL2->L2_VALDESC - SL2->L2_DESCPRO

	// GARANTIA ESTENDIDA
	ElseIf !Empty(SL2->L2_GARANT)
		cVlrItem := Str( a410Arred(SL2->L2_VRUNIT * SL2->L2_QUANT, "L2_VLRITEM"), nTmVlrItem,nDecimais )
		LjNFCeGE( 1, {SL2->L2_PRODUTO, SL2->L2_DESCRI, cVlrItem, SL2->L2_NSERIE, SL2->L2_GARANT} )

	ElseIf lItemGE
		aTotNaoFis[2] += SL2->L2_PRCTAB - SL2->L2_VALDESC - SL2->L2_DESCPRO
		cVlrItem := Str( a410Arred(SL2->L2_VRUNIT * SL2->L2_QUANT, "L2_VLRITEM"), nTmVlrItem,nDecimais )
		LjNFCeGE( 2, {SL2->L2_PRODUTO, SL2->L2_DESCRI, cVlrItem, SL2->L2_NSERIE, Nil} )

	// SERVIวO - realizar implementa็ใo
	ElseIf lItemServ                                                                                                                         
		aTotNaoFis[3] += a410Arred(SL2->L2_PRCTAB * SL2->L2_QUANT, "L2_VLRITEM") - SL2->L2_VALDESC - SL2->L2_DESCPRO
	EndIf

	If aSeek[1]
		RestArea(aArea)
		RestArea(aSL2Area)
	EndIf

Return Nil


//-------------------------------------------------
/*/{Protheus.doc} LjNFCeGE
Realiza as opera็๕es referente a Garantia Estendida
@param nOpcao	indica qual opera็ใo deverแ ser realizada
@param aItemGE	dados do item garantido ou do tipo garantia estendida
@author Varejo
@version P11.8
@since   12/08/2014
@return  Nil
/*/
//-------------------------------------------------
Static Function LjNFCeGE(nOpcao, aItemGE)

	Local aAuxRelGar:= {}	//item garantido (possui um produto de garantia estendida vinculado)
	Local aAuxRelGer:= {}	//item de garantia estendida
	Local cImpRGer	:= SuperGetMV("MV_RELGART",,"U_LOJR600A") // Nome do fun็ใo que imprime Relat๓rio Gerencial
	Local nI		:= 0	//contador
	Local nAuxRelGer:= 0	//quantidade de itens garantidos por Garantia Estendida
	Local nAuxRelGar:= 0	//quantidade de itens de Garantia Estendida
	Local nNRMoeda	:= 1	//Conte๚do de nMoedaCor (Private do Loja701).

	Default aItemGE	:= {}
	Default nOpcao	:= 0

	LjGrvLog(Nil,"Realiza as operacoes referente a Garantia Estendida",nOpcao)

	//adiciona o item garantido para que seja impresso no termo de garantia
	If nOpcao == 1
		aAuxRelGer := Aclone( LjxGetRGer() )
		Aadd( aAuxRelGer, aItemGE )
		LjxSetRGer( aAuxRelGer )

	//add o item de garantia estendida para que seja impresso no termo de garantia
	ElseIf nOpcao == 2
		aAuxRelGer := aClone( LjxGetRGer() )
		If Len(aAuxRelGer) > 0
		//verifica se o produto de GE ้ o igual ao item amarrado ao produto garantido
			If Atail(aAuxRelGer)[5] == aItemGE[1]
				aAuxRelGar := aClone( LjxGetRGar() )
				Aadd( aAuxRelGar, aItemGE )
				LjxSetRGar( aAuxRelGar )
			EndIf
		EndIf

	//realiza a impressใo do termo de Garantia Estendida
	ElseIf nOpcao == 3
	
		If ExistFunc(cImpRGer)
			aAuxRelGer := aClone( LjxGetRGer() )
			aAuxRelGar := aClone( LjxGetRGar() )

			nAuxRelGer := Len(aAuxRelGer)
			nAuxRelGar := Len(aAuxRelGar)
			
			If Type("nMoedaCor") <> "U"
				nNRMoeda  	:= nMoedaCor
			EndIf
        
			LjGrvLog(Nil,"Vai chamar a impressao da Garantia Estendida",cImpRGer)

			If nAuxRelGer == nAuxRelGar
				For nI := 1 to nAuxRelGer
					LjGrvLog(Nil,"Executa a impressao da Garantia Estendida",cImpRGer)
					&cImpRGer.(	aAuxRelGer[nI][1],;		//C๓digo do produto comum
									aAuxRelGer[nI][2],;		//Descri็ใo do produto comum
									aAuxRelGer[nI][3],;		//Valor do produto comum
									aAuxRelGer[nI][4],;		//N๚mero da s้rie do produto comum
									aAuxRelGar[nI][1],;		//C๓digo do produto garantia
									aAuxRelGar[nI][2],;		//Descri็ใo do produto garantia
									aAuxRelGar[nI][3],;		//Valor do produto garantia
									SA1->A1_NOME	,;			//Nome do cliente
									nNRMoeda,;					//N๚mero da moeda
									.F.,;						//Se ้ um servi็o financeiro
									.T. )						//Se ้ um POS PDV
				Next nI
			EndIf
		EndIf

	EndIf

	LjGrvLog(Nil,"Fim da funcao de operacoes referente a Garantia Estendida")

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  LjNFCeInfA บ Autor	ณVarejo				 บ Data ณ  05/09/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Alimenta o bloco Z. Informa็ใo Adicional da NF-e 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณcXML - XML com o bloco Z do layout 3.10 (NT2013.005 v1.03) บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjNFCeInfA()

	Local cXML		:= ""
	Local nTamVar	:= 0
	Local nGrupos	:= 0
	Local nI		:= 0
	Local nY		:= 0
	//Local nSubGrupos:= 0 
	//Local nX		:= 0
	Local lLj7085	:= ExistBlock("LJ7085")					//indica se o ponto de entrada estแ compilado
	Local cMensagem	:= SuperGetMV("MV_LJFISMS",, "")
	Local aInfAdic	:= {}
	Local lImpEntTrb :=	SuperGetMv("MV_ENTETRB",.F.,.F.) .AND.  ;
						SL2->(ColumnPos("L2_TOTFED")) > 0 .AND. ;
						SL2->(ColumnPos("L2_TOTEST")) > 0 .AND. ;
						SL2->(ColumnPos("L2_TOTMUN")) > 0 	//verifica se esta apto a utilizar a Nova Lei da Transparencia
	Local cLeiTransp	:= ""								//mensagem da nova Lei da Transparencia
	Local cLeiFECP		:= ""								// Mensagem da Lei de Fundo de Combate e Erradia็ใo da Probreza
	Local nValFECPtot	:= 0	// Valor total do FECP
	Local lFECP 		:= ExistFunc("Lj950FECP") .AND. LjAnalisaLeg(74)[1]	//indica se imprime o texto referente ao FECP
	Local lTSSDemoOff	:= .F.	// Parametro TSS demo
	Local cMobNFCETSS	:= "0"	// Tipo do TSS mobile
	Local lL2FECP		:= SL2->( ColumnPos("L2_ALQFECP") > 0 .AND. ColumnPos("L2_VALFECP") > 0 )

	cMobNFCETSS	:= STFGetCfg("cMobNFCETSS", "0")
	lTSSDemoOff := IIF(ValType(cMobNFCETSS)="U", .F., cMobNFCETSS == "9")

	If lLj7085
		aInfAdic := ExecBlock( "LJ7085", .F., .F. )
		If ValType(aInfAdic) <> "A"
			aInfAdic := { }
		EndIf
	Else
		//macro-executa o parametro MV_LJMSGFIS
		If Substr(cMensagem,1,1)=="&"
			cMensagem := &( Substr(cMensagem,2,Len(cMensagem)) )
		EndIf
		cMensagem := AllTrim(cMensagem)

		//se o parametro tiver vazio, verifica a mensagem do campo LG_MSGCUP do Cadastro de Estacao
		If Empty(cMensagem)
			cMensagem := AllTrim(SLG->LG_MSGCUP)
		EndIf

		If lTSSDemoOff
			cMensagem := Upper("NFCe Demonstracao - Documento sem valor Fiscal") + " " + cMensagem
		EndIf

		If !Empty(cMensagem)
			aInfAdic := { {Nil, cMensagem} }
		EndIf

	EndIf


	//tratamento para nova Lei da Transparencia
	If lImpEntTrb

		//Valida se existe nDecimais, variavel ้ Privete declarada no Loja701
		If Type("nDecimais") == "U"
			nDecimais := MsDecimais(1)	// Quantidade de casas decimais
		EndIf
	
		cLeiTransp := Lj950ImpNC( 	aNFCeW02[14][1]		, aNFCeW02[14][2][1], nDecimais			, .T.,;
									aNFCeW02[14][2][2]	, aNFCeW02[14][2][3], aNFCeW02[14][2][4])

		If !Empty(cLeiTransp)
			If Len( aInfAdic ) > 0
				//Se a posicao da tag infCpl estiver preenchida, concatenamos a mensagem da Lei dos Impostos
				// usamos o pipe para que haja a quebra de linha na impressao do DANFE
				cLeiTransp := Alltrim(cLeiTransp)
				If !Empty( aInfAdic[1][2] )
					aInfAdic[1][2] := aInfAdic[1][2] + "|" + cLeiTransp
				//senao adicionamos somente a mensagem da lei dos impostos a tag infCpl
				Else
					aInfAdic[1][2] := aInfAdic[1][2] + cLeiTransp
				EndIf
			Else
				aInfAdic := { {Nil, cLeiTransp} }
			EndIf
		EndIf

	EndIf

	//verifica se ้ obrigat๓rio o uso do FECP e se o array possui o seu valor (posicao [6])
	If lFECP .AND. ( lL2FECP .OR. (Len(aICMSST) > 0 .AND. Len(aICMSST[1][2]) >= 6) )

		If lL2FECP
			nValFECPtot := aNFCeW02[02][3] := 0 //vFCP
		Else
			For nI := 1 to Len(aICMSST)
				nValFECPtot += aICMSST[nI][2][6]
			Next nI
		EndIf
	
		cLeiFECP := AllTrim( Lj950FECP(nValFECPtot) )
	
		If !Empty(cLeiFECP)
			If Len(aInfAdic) > 0
				If !Empty(aInfAdic[1][2])
					aInfAdic[1][2] := aInfAdic[1][2] + "|" + cLeiFECP
				Else
					aInfAdic[1][2] := aInfAdic[1][2] + cLeiFECP
				EndIf
			Else
				aInfAdic := { {Nil, cLeiFECP} }
			EndIf
		EndIf
	EndIf

	//os grupos sใo: infAdic / obsCont / obsFisco / procRef
	nGrupos := Len(aInfAdic)
	If nGrupos > 0 .AND. nGrupos <= 4
		cXML := "<infAdic>"

		For nI := 1 to nGrupos
	
			If nI == 1
	
				For nY := 1 to 2
				
					If ValType(aInfAdic[nI][nY]) == "C"
						nTamVar := Len( aInfAdic[nI][nY] )
	
					//--
					//Os trechos estใo comentados, pois vamos verificar quem deverแ preencher as tags:
					// <infAdFisco>, <obsCont>, <obsFisco> e <procRef>.
					// Caso seja o cliente, ele poderแ reaproveitar o ponto de entrada LJ7085
					//---
	
					/*
					//tamanho maximo para a tag infAdFisco			
					If nY == 1 .AND. nTamVar > 0 .AND. nTamVar <= 2000					
						cXML += "<infAdFisco>" + aInfAdic[nI][nY] + "</infAdFisco>"
					*/
									
					//tamanho maximo para a tag infCpl
						If nY == 2 .AND. nTamVar > 1 .AND. nTamVar <= 5000
							cXML +=	"<infCpl>" + aInfAdic[nI][nY] + "</infCpl>"
						Else
							Loop
						EndIf
					Else
						Loop
					EndIf
				Next
	
			Else
			/*
			nSubGrupos := Len( aInfAdic[nI] )		
			
			For nX := 1 to nSubGrupos
	
				For nY := 1 to 2
					If ValType(aInfAdic[nI][nX][nY]) <> "C"
						Exit
					EndIf
				Next
	
				Do Case
					Case nI == 2
						cXML += "<obsCont>"
						cXML += 	"<xCampo>" + aInfAdic[nI][nX][1] + "</xCampo>"
						cXML += 	"<xTexto>" + aInfAdic[nI][nX][2] + "</xTexto>"
						cXML += "</obsCont>"
			
					Case nI == 3
						cXML += "<obsFisco>"
						cXML += 	"<xCampo>" + aInfAdic[nI][nX][1] + "</xCampo>"
						cXML += 	"<xTexto>" + aInfAdic[nI][nX][2] + "</xTexto>"
						cXML += "</obsFisco>"
	
					Case nI == 4
						cXML += "<procRef>"
						cXML += 	"<nProc>" + aInfAdic[nI][nX][1] + "</nProc>"
						cXML += 	"<indProc>" + aInfAdic[nI][nX][2] + "</indProc>"
						cXML += "</procRef>"
				EndCase
			Next
			*/
			EndIf
		Next
		cXML +=	"</infAdic>"
	EndIf

	//retiramos os acentos e codificamos o XML conforme as normas do UTF-8
	If ExistFunc("LjRmvChEs")
		cXML := LjRmvChEs(cXML)
	Else
		cXML :=  RmvChrEsp(cXML)
	EndIf
	cXML := EnCodeUTF8(cXML)

Return cXML


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  LjCodIBGE บ Autor	ณVarejo				 บ Data ณ  24/09/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna o C๓digo do Munํcipio do IBGE			 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณcCodIBGE - C๓digo do Munํcipio perante o IBGE				  บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJNFCE		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LjCodIBGE(cUF, cCodMun)

	Local cCodIBGE	:= ""	//c๓digo do municํpio do IBGE
	Local nPos		:= 0	//posi็ใo de um determinado elemento no array
	Local aUF		:= {}	//array com os c๓digos das UF

	Default cUF		:= ""
	Default cCodMun := ""

	If cUF <> "EX"
		Aadd( aUF, {"RO","11"} )
		Aadd( aUF, {"AC","12"} )
		Aadd( aUF, {"AM","13"} )
		Aadd( aUF, {"RR","14"} )
		Aadd( aUF, {"PA","15"} )
		Aadd( aUF, {"AP","16"} )
		Aadd( aUF, {"TO","17"} )
		Aadd( aUF, {"MA","21"} )
		Aadd( aUF, {"PI","22"} )
		Aadd( aUF, {"CE","23"} )
		Aadd( aUF, {"RN","24"} )
		Aadd( aUF, {"PB","25"} )
		Aadd( aUF, {"PE","26"} )
		Aadd( aUF, {"AL","27"} )
		Aadd( aUF, {"MG","31"} )
		Aadd( aUF, {"ES","32"} )
		Aadd( aUF, {"RJ","33"} )
		Aadd( aUF, {"SP","35"} )
		Aadd( aUF, {"PR","41"} )
		Aadd( aUF, {"SC","42"} )
		Aadd( aUF, {"RS","43"} )
		Aadd( aUF, {"MS","50"} )
		Aadd( aUF, {"MT","51"} )
		Aadd( aUF, {"GO","52"} )
		Aadd( aUF, {"DF","53"} )
		Aadd( aUF, {"SE","28"} )
		Aadd( aUF, {"BA","29"} )
	
		nPos := aScan( aUF, {|x| x[1] == cUF} )
		If nPos > 0
			cCodIBGE := aUF[nPos][2] + AllTrim(cCodMun)
		EndIf
	Else
		cCodIBGE := "99" + "99999"
	EndIf

Return cCodIBGE

//------------------------------------------------------------------------------
/*/{Protheus.doc} LjNFCeCard
Retorna os dados referentes a transa็ใo TEF, para que seja 
utilizado na tag <card> do grupo YA. Formas de Pagamento
@param cFormaPgto Sigla da forma de pagamento
@param cAdmFin 	C๓digo da administradora financeira
@param cIDCard	Se for Multi-TEF, utiliza o ID da transa็ใo
@author Varejo
@version P11.8
@since   08/10/2014
@return  aCard	Array com [1]CNPJ [2]C๓digo da Bandeira [3]C๓digo da Transa็ใo TEF
/*/
//------------------------------------------------------------------------------
Static Function LjNFCeCard(cFormaPgto, cAdmFin, cIDCard)

Local aCard		:= {}					//retono da fun็ใo com os dados da transa็ใo
Local aArea		:= GetArea()			//armazena a area corrente
Local aAreaSA1	:= SA1->( GetArea() )	//armazena a area do SA1
Local nI		:= 0					//contador
Local nPos		:= 0					//posi็ใo de determinado elemento no array
Local nTamA1COD := TamSX3("A1_COD")[1]	//tamanho do campo A1_COD
Local nTamAECOD := TamSX3("AE_COD")[1]	//tamanho do campo AE_COD
Local cAutTEF	:= ""
Local ctpIntegra:= '2'
Local lFoundSA1	:= .F.
Local lIsSitef	:= .F.
Local lIsDiscado:= .F.
Local aAreaSL4	:= {}

Default cFormaPgto	:= ""
Default cAdmFin		:= ""
Default cIDCard		:= ""

//obtemos o codigo da administradora financeira conforme cadastrada no SA1
cAdmFin := PadR( SubStr(cAdmFin,1,nTamAECOD), nTamA1COD )

DbSelectArea("SA1")
SA1->( DbSetOrder(1) )	//A1_FILIAL + A1_COD + A1_LOJA
lFoundSA1 := SA1->(MsSeek(xFilial("SA1") + cAdmFin)) .AND. !Empty(SA1->A1_CGC)	//apgtos

//verifica se utiliza a DLL do CLISITEF
If lFoundSA1

	lIsSitef	:=	(cTipTef == "6" .AND. Type("oTef") == "O" .AND.; 
					ValType(oTef:lTEFOk) == "L" .AND. oTef:lTEFOk .AND. Type("oTef:ARETCARTAO") == "A")
				
	lIsDiscado	:=	cTipTef == "4" .AND. Type("aTEFDados") == "A"

	If  (AllTrim(SL1->L1_VENDTEF) == "S") .Or. (SL1->L1_CARTAO > 0) .OR. (SL1->L1_VLRDEBI > 0) 
		aAreaSL4 := SL4->(GetArea())
		
		SL4->(DbSetOrder(1)) //L4_FILIAL + L4_NUM + L4_ORIGEM
		SL4->(DbSeek(SL1->L1_FILIAL+SL1->L1_NUM))
		
		While !SL4->(Eof()) .And. (SL4->(L4_FILIAL+L4_NUM) == SL1->(L1_FILIAL+L1_NUM))
				//o array de retorno deve ser de 1 dimensใo com 4 posi็๕es, qdo tenho mais 
				//que 1 parcela ele preenche com todos sendo que s๓ preciso de primeira parcela para enviar a Tag		
			If	AllTrim(Upper(SL4->L4_FORMA)) == AllTrim(Upper(cFormaPgto)) .And.;
				( (Empty(AllTrim(SL4->L4_FORMAID))) .Or. (AllTrim(SL4->L4_FORMAID) == AllTrim(cIDCard)) ) .And.;
				!Empty(AllTrim(SL4->L4_INSTITU)) .And. (!Empty(AllTrim(SL4->L4_AUTORIZ)) .Or. !Empty(AllTrim(SL4->L4_DOCTEF)))
				
				//indica que o TEF ้ integrado ao sistema, portanto serแ enviado todas os elementos do grupo <card>
				cTpIntegra := '1'
		
				//Tipo de Integra็ใo para pagamento - integrado
				Aadd( aCard, cTpIntegra )
		
				//CNPJ da Credenciadora de CD/CD
				Aadd( aCard, AllTrim(SA1->A1_CGC) )
		
				//Bandeira da Operadora de CC/CD
				Aadd( aCard,  LjRetTBand(SL4->L4_INSTITU) )
		
				//N๚mero de Autoriza็ใo da Opera็ใo
				cAutTef := AllTrim(SL4->L4_AUTORIZ)
				If EmpTy(cAutTef)
					cAutTef := AllTrim(SL4->L4_NSUTEF)
					If EmpTy(cAutTef)
						cAutTef := AllTrim(SL4->L4_DOCTEF)
						If EmpTy(cAutTef)
							cTpIntegra := '2'
						EndIf
					EndIf
				EndIf
			
				Aadd(aCard, cAutTef)
			EndIf
			
			/*Saio da fun็ใo para que o retorno seja 4 conforme esperado, independente
			da quantidade de vezes do CC/CD e a fun็ใo que chama essa, faz um looping 
			por forma e por id do cartใo (quando MV_TEFMULT = .T. )*/
			If Len(aCard) > 0
				Exit
			EndIf
			
			SL4->(DbSkip())
		End
			
		RestArea(aAreaSL4)
	EndIf	

	If (Len(aCard) == 0) .Or. (cTpIntegra == '2')
		
		aCard := {} 
		
		//verifica se utiliza a DLL do CLISITEF
		If lIsSitef
		
			nPos := aScan( oTef:ARETCARTAO, {|x| x:CFORMA == cFormaPgto .AND. AllTrim(x:CIDCART) == AllTrim(cIDCard)} )
			If nPos > 0
		
				//indica que o TEF ้ integrado ao sistema, portanto serแ enviado todas os elementos do grupo <card>
				cTpIntegra := '1'
		
				//Tipo de Integra็ใo para pagamento - integrado
				Aadd( aCard, cTpIntegra )
		
				//CNPJ da Credenciadora de CD/CD
				Aadd( aCard, AllTrim(SA1->A1_CGC) )
		
				//Bandeira da Operadora de CC/CD
				Aadd( aCard,  LjRetTBand(oTef:ARETCARTAO[nPos]:CDESCADM) )
		
				//N๚mero de Autoriza็ใo da Opera็ใo
				cAutTef := oTef:ARETCARTAO[nPos]:CAUTORIZA
				If EmpTy(cAutTef)
					cAutTef := oTef:ARETCARTAO[nPos]:cNSUSITEF
					If EmpTy(cAutTef)
						cAutTef := oTef:ARETCARTAO[nPos]:cNsuAutor
						If EmpTy(cAutTef)
							cTpIntegra := '2'
						EndIf
					EndIf
				EndIf
			
				Aadd(aCard, cAutTef)
			EndIf
		ElseIf NMODULO == 12 .AND. lIsDiscado
			/*
			Quando for MULTI-TEF, o L4_FORMAID ้ a pr๓pria posi็ใo do aDadosTEF,
			pois esse array serแ montado na mesma ordem que o ID do Cartao foi informado.
			Jแ quando NAO for MULTI-TEF, s๓ haverแ uma posi็ใo do aTEFDados.
			*/
			If Empty(cIDCard)
				nPos := 1
			Else //MV_TEFMULT habilitado
				nPos := Val(cIDCard)
			EndIf
		
			If nPos > 0		
		
				//indica que o TEF ้ integrado ao sistema, portanto serแ enviado todas os elementos do grupo <card>
				cTpIntegra := '1'
		
				//Tipo de Integra็ใo para pagamento - integrado
				Aadd( aCard, cTpIntegra )
		
				//CNPJ da Credenciadora de CD/CD
				Aadd( aCard, AllTrim(SA1->A1_CGC) )
		
				//Bandeira da Operadora de CC/CD
				cTbBand := LjRetTBand(aTEFDados[nPos][18])
				If !Empty( cTbBand )
					Aadd( aCard, cTbBand )
				Else
					cTpIntegra := '2'
				EndIf
		
				//N๚mero de Autoriza็ใo da Opera็ใo
				If Empty(aTEFDados[nPos][5])
					cTpIntegra := '2'
				EndIf
				Aadd( aCard, AllTrim(aTEFDados[nPos][5]) )
			EndIf
		EndIf
	EndIf
EndIf

If cTpIntegra == '2'

	aCard := {}

//Tipo de Integra็ใo para pagamento - nao integrado
	Aadd( aCard, cTpIntegra )

//CNPJ da Credenciadora de CD/CD
	Aadd( aCard, Nil )

//Bandeira da Operadora de CC/CD
	Aadd( aCard, LjRetTBand(cAdmFin) )

//N๚mero de Autoriza็ใo da Opera็ใo
	Aadd( aCard, Nil )

EndIf

//restauramos as areas
SA1->( RestArea(aAreaSA1) )
RestArea( aArea )

Return aCard

//------------------------
/*/{Protheus.doc} LjXMLNFCe
Atraves da funcao XMLParser, transforma um XML em um objeto
@cXML - conteudo do arquivo XML
@author  Varejo
@version P11
@since   16/01/2015
@return  aRet - [1]: indica se houve sucesso na conversao do arquivo XML / [2]: objeto convertido
/*/
//------------------------
Function LjXMLNFCe(cXML)

	Local aRet	 := Array(2)
	Local oXML				// objeto do XML convertido
	Local lRet	 := .T.		// indica se XMLParser foi executado com sucesso
	Local cAviso := ""
	Local cErro	 := ""

	oXML := XMLParser(cXML, "_", @cAviso, @cErro)

//Verifica se conseguiu montar o objeto do XML
	If !Empty(cAviso) .OR. !Empty(cErro)
		lRet := .F.

		If !IsBlind()
			If !Empty(cAviso)
				Aviso(STR0012,cAviso)	//"NFC-e: Aviso ao Converter XML"
			EndIf

			If !Empty(cErro)
				Aviso(STR0013,cErro)	//"NFC-e: Nใo conformidade ao Converter XML"
			EndIf
		Else
			If !Empty(cAviso)
				Conout(STR0012,cAviso)	//"NFC-e: Aviso ao Converter XML"
			EndIf

			If !Empty(cErro)
				conout(STR0013,cErro)	//"NFC-e: Nใo conformidade ao Converter XML"
			EndIf
		EndIf
	EndIf

	aRet[1] := lRet
	aRet[2] := oXML

Return aRet

/*/{Protheus.doc} Lj7NfceVer
Fun็ใo responsแvel por verificar se a versใo do parametro estแ correta
@lExecAuto - Se mostra mensagem ou nใo.
@author  Varejo
@version P11
@since   12/02/2015
@return  lRet / .T. -> Versใo atual ou superior / .F. -> Versใo antiga/descontinuada
/*/
Function Lj7NfceVer(lExecAuto)
	Local lRet			:= .T.
	Local cParamVersao	:= AllTrim(SuperGetMV("MV_VERNFCE",, "3.10")) //versใo da NFC-e no parametro
	Local cMsg			:= STR0027 + cParamVersao + STR0028 + "3.10|4.00" + STR0029 //#"Versใo '" ##"' da NFC-e foi descontinuada pela SEFAZ. Efetue a configura็ใo para versใo '" ###"' ou superior."

	Default lExecAuto	:= .F. //Se execauto nao exibe mensagem.

	If !(cParamVersao $ "3.10|4.00")
		lRet := .F.
		If lExecAuto
			ConOut(cMsg)
			Help( ,, "NFCEVERSAO",, cMsg, 1, 0 )
		Else
			MsgInfo(cMsg, STR0003) //Aten็ใo
		EndIf
	EndIf

Return lRet

/*/{Protheus.doc} LjChvNFCe
Fun็ใo responsแvel em chegar a chave eletronica da NFC-e
@author  Varejo
@version P11
@since   12/06/2015
@return  cChvNFCe
@obs	 Somente em casos de retransmissใo (casos especiais) de NFC-e que a chave deve ser reaproveitada
/*/
Function LjChvNFCe()

	Local cCodIBGE		:= ""	//Codigo do IBGE referente a UF
	Local cChvNFCe		:= ""	//Chave Eletronica da NFC-e
	Local cMvModNFCe	:= ""	//Modalidade da NFC-e obtida do TSS
	Local aMvModNFCe	:= {}	//[1] executado com suceso [2] conteudo do parametro
	Local aGetMvTSS		:= {}	//[1] executado com suceso [2] conteudo do parametro

//Tratamento para CNPJ e Estado de Entrega/Cobran็a
	If lEndFis
		cCodIBGE := LjCodIBGE( SM0->M0_ESTENT )
	Else
		cCodIBGE := LjCodIBGE( SM0->M0_ESTCOB )
	EndIf

//Obtemos a e MODALIDADE do TSS
	aGetMvTSS := LjGetMVTSS("MV_MODNFCE", "1")
	If aGetMvTSS[1]
		cMvModNFCe := SubStr( aGetMvTSS[2], 1, 1 )
		If cMvModNFCe == "2"
			cMvModNFCe := "9"
		EndIf
	EndIf

//valor da tag <Id="NFe'> e valor do campo SL1->L1_KEYNFCE
	cChvNFCe :=	cCodIBGE +									;	// cUF
	SubStr( DtoS( SL1->L1_EMISNF ), 3, 2 ) +	;
		SubStr( DtoS( SL1->L1_EMISNF ), 5, 2 ) +	;	// AAMM
	AllTrim( SM0->M0_CGC ) + 					;	// CNPJ
	"65" +										;	// mod
	PadL( allTrim( SL1->L1_SERIE ), 3, "0" ) +	;	// serie
	StrZero( Val( SL1->L1_DOC ), 9 ) +			;	// nNF
	cMvModNFCe +								;	// tpEmis (modalidade)
	StrZero( Val(SubStr(SL1->L1_DOC, 2, 8)), 8 )	// cNF

	cChvNFCe += Modulo11( cChvNFCe )							// cDV

Return cChvNFCe

//----------------------------------------------------------------
/*/{Protheus.doc} LjNFCeGtID
Fun็ใo responsavel em retornar o status das NFC-e que estao no TSS,
baseado em alguns campos da tabela SPED050.
Os campos retornados de cada nota pelo TSS sใo:
"AMBIENTE", "MODALIDADE", "STATUS", "STATUSCANC" e "MODELO".
@param	 aNFCeID - vetor com as notas que serao consultadas (SERIE+DOC)
@author  Varejo
@version P11.8
@since   08/09/2015
@return	 aRetDados - vetor com o status de cada NFC-e
/*/
//----------------------------------------------------------------
Function LjNFCeGtID( aNFCeID, cModDoc )

Local cIDEnt		:= ""	//codigo da Entidade (IDENT da SPED001)
Local cNFCeID		:= ""	//SERIE+DOC que serao consultados (separados por ;)
Local cURLTSS		:= ""	//URL do servidor TOTVS SPED Services
Local cErro			:= ""	//armazena o erro se nao for possivel efetuar a consulta no TSS
Local nI			:= 0
Local nPosAmb		:= 0	//posicao do campo AMBIENTE no vetor retornado pelo TSS
Local nPosMod		:= 0	//posicao do campo MODALIDADE no vetor retornado pelo TSS
Local nPosStatus	:= 0	//posicao do campo STATUS no vetor retornado pelo TSS
Local nPosStCanc	:= 0	//posicao do campo STATUSCANC no vetor retornado pelo TSS
Local nPosModDoc	:= 0	//posicao do campo MODELO no vetor retornado pelo TSS
Local nPosStDPEC	:= 0	//posicao do campo STATUSDPEC no vetor retornado pelo TSS
Local lRetWS		:= .F.	//indica se o metodo do WS foi executado com sucesso
Local aAux			:= {}	//vetor auxiliar para armazenar o retorno de cada nota
Local aRetDados		:= {}	//vetor com o retorno dos dados das NFC-e
Local aNFEID		:= {}	//vetor com o retorno do TSS
Local oWs			:= Nil

Default aNFCeID		:= {}	//vetor com as NFEID (SERIE+DOC) que serao consultados
Default cModDoc		:= "65"

// Obtem a URL do TSS
If cModDoc == "65"
	cURLTSS := AllTrim( GetNewPar("MV_NFCEURL","http://") )
Else
	cURLTSS	:= AllTrim( GetNewPar("MV_SPEDURL","http://") )
EndIf

// Obtem a Entidade do Servidor TSS
cIDEnt 	:= LjTSSIDENT("65")

//separamos cada NFEID por ponto e virgula ';'
For nI := 1 to Len( aNFCeID )
	cNFCeID += aNFCeID[nI]
	cNFCeID += ';'
Next

If cIDEnt <> Nil

	oWS								:= WSNFESBRA():New()
	oWS:_URL						:= cURLTSS + "/NFESBRA.apw"
	oWS:cUSERTOKEN					:= "TOTVS"
	oWS:cID_ENT						:= cIDEnt

	oWS:oWSNFEIDENTRADA:CID			:= cNFCeID
	oWS:oWSNFEIDENTRADA:CMODELO 	:= "NFE"	//apesar de ser NFE, obtemos a NFCE atraves do campo MODELO
	oWS:oWSNFEIDENTRADA:CSEPARATOR	:= ";"		//caracter separador de nota
	oWS:oWSNFEIDENTRADA:NTYPESEP 	:= 2

	/*
		Executa o metodo GETDADOSNFEID do webservice NFESBRA
	*/
	lRetWS := oWS:GETDADOSNFEID()

	/*
		Trata o retorno do metodo
	*/
	If ValType(lRetWS) <> "L" .OR. !lRetWS

		lRetWS := .F.

		If Empty( GetWscError(3) )
			cErro := GetWscError(1)
		Else
			cErro := GetWscError(3)
		EndIf

		If !isBlind()
			Alert(cErro)
		Else
			conout(cErro)
		EndIf

		LjGrvLog(Nil, "Erro ao executar o metodo GETDADOSNFEID: ", cErro)

	Else

		aNFEID := aClone(oWS:OWSGETDADOSNFEIDRESULT:OWSNFEIDSAI)
	
		//verifica se foi retornado algum dado
		If Len( aNFEID ) > 0

			// obtem a posicao dos campos que serao adicionados no array que sera retornado
			nPosAmb 	:= Ascan( aNFEID[1]:OWSCMPSTRUCT:OWSCAMPO, {|x| x:CCMPNAME == "AMBIENTE"} )
			nPosMod 	:= Ascan( aNFEID[1]:OWSCMPSTRUCT:OWSCAMPO, {|x| x:CCMPNAME == "MODALIDADE"} )
			nPosStatus 	:= Ascan( aNFEID[1]:OWSCMPSTRUCT:OWSCAMPO, {|x| x:CCMPNAME == "STATUS"} )
			nPosStCanc 	:= Ascan( aNFEID[1]:OWSCMPSTRUCT:OWSCAMPO, {|x| x:CCMPNAME == "STATUSCANC"} )
			nPosModDoc 	:= Ascan( aNFEID[1]:OWSCMPSTRUCT:OWSCAMPO, {|x| x:CCMPNAME == "MODELO"} )
			nPosStDPEC 	:= Ascan( aNFEID[1]:OWSCMPSTRUCT:OWSCAMPO, {|x| x:CCMPNAME == "STATUSDPEC"} )

			For nI := 1 to Len( aNFEID )

				// verifica se o modelo de documento ้ NFC-e
				If aNFEID[nI]:OWSCMPSTRUCT:OWSCAMPO[nPosModDoc]:CCMPVALUE == cModDoc

					// [1]-NFE_ID (L1_SERIE + L1_DOC)
					Aadd(aAux, aNFEID[nI]:CID)

					// [2]-AMBIENTE
					If nPosAmb > 0
						Aadd(aAux, aNFEID[nI]:OWSCMPSTRUCT:OWSCAMPO[nPosAmb]:CCMPVALUE)
					Else
						Aadd(aAux, "")
					EndIf

					// [3]-MODALIDADE
					If nPosMod > 0
						Aadd(aAux, aNFEID[nI]:OWSCMPSTRUCT:OWSCAMPO[nPosMod]:CCMPVALUE)
					Else
						Aadd(aAux, "")
					EndIf
				
					// [4]-STATUS
					If nPosStatus > 0
						Aadd(aAux, aNFEID[nI]:OWSCMPSTRUCT:OWSCAMPO[nPosStatus]:CCMPVALUE)
					Else
						Aadd(aAux, "")
					EndIf
				
					// [5]-STATUSCANC
					If nPosStCanc > 0
						Aadd(aAux, aNFEID[nI]:OWSCMPSTRUCT:OWSCAMPO[nPosStCanc]:CCMPVALUE)
					Else
						Aadd(aAux, "")
					EndIf				

					//[6]-STATUSDPEC
					If nPosStDPEC > 0
						Aadd(aAux, aNFEID[nI]:OWSCMPSTRUCT:OWSCAMPO[nPosStDPEC]:CCMPVALUE)
					Else
						Aadd(aAux, "")
					EndIf

				EndIf

				If Len(aAux) > 0
					//adiciona as informacoes no array que sera retornado
					Aadd(aRetDados, aClone(aAux))

					//limpa o array auxiliar
					aSize(aAux,0)
				EndIf

			Next

			// destroi o aNFEId e o aAux
			aSize(aNFEID,0)
			aNFEID := Nil
			aAux := Nil

		Else
			LjGrvLog( Nil, "Nao foi retornado nenhuma informacao sobre as notas")
		EndIf

	EndIf
	
	// destroi o objeto oWS
	If ValType(oWS) == "O"
		FreeObj(oWS)
		oWS := Nil
	EndIf

EndIf

Return aRetDados


//----------------------------------------------------------------
/*/{Protheus.doc} LjNFCeSupl
Alimenta o bloco "ZX. Informa็๕es Suplementares da Nota Fiscal"
@param	 cPreXML - arquivo XML gerado at้ o momento
@author  Varejo
@version P11.8
@since   30/09/2015
@return	 cXML - XML com o bloco ZX, layout 3.10 (NT2015.002)
/*/
//----------------------------------------------------------------
Static Function LjNFCeSupl( cPreXML )

	Local cXML			:= ""	//XML retornado com o bloco ZX
	Local cURLQrCode 	:= ""	//link de consulta do QR-Code gerado antes do envio da NFC-e
	Local cURLCP		:= ""	//URL de consulta publica
	Local cMvAmbNFCe	:= ""	//Codigo do Ambiente
	Local aGetMvTSS		:= {}
	Local cMvVerNFCe	:= ""

	Default cPreXML		:= ""

	LjGrvLog("", "XML usado para geracao da tag infNFeSupl", cPreXML )

	//obtemos o link de consulta do qr-code
	cURLQrCode := LJQRCODE_2(cPreXML)

	//Obtemos o AMBIENTE do TSS
	aGetMvTSS := LjGetMVTSS("MV_AMBNFCE","2")
	If aGetMvTSS[1]
		cMvAmbNFCe := SubStr( aGetMvTSS[2], 1, 1 )
	EndIf

	//Obtemos a versao da NFC-e do TSS
	aGetMvTSS := LjGetMVTSS("MV_VERNFCE")
	If aGetMvTSS[1]
		cMvVerNFCe := AllTrim(aGetMvTSS[2])
	EndIf

	//Obtem o link de consulta publica
	cURLCP := LjNFCeURL(cMvAmbNFCe, .T. /*lURLChave*/)

	cXML += '<infNFeSupl>'
	cXML += 	'<qrCode><![CDATA[' + cURLQrCode +']]></qrCode>'
	If cMvVerNFCe >= "4.00"
		cXML +=	'<urlChave>' + cURLCP + '</urlChave>'
	EndIf
	cXML += '</infNFeSupl>'

Return cXML


//------------------------------------------------
/*/{Protheus.doc} LJQRCODE_2
Retorna o link de consulta do QR-Code
@param	 cXML - arquivo XML da venda
@param	 cXMLSig - arquivo XML assinado pelo TSS
@author  Varejo
@version P11.8
@since   30/09/2015
@obs	 Substituira a funcao LjNFCeQRCo, pois oferece melhor desempenho, al้m de nใo precisar de variaveis Private.
		 Cuidado ao alterar algum X2Path, pois eles sao case sensitive
@return	 cURLQRCode - Link de consulta do QR-Code
/*/
//------------------------------------------------
Static Function LJQRCODE_2(cXML, cXMLSig)

	Local c_chNFe	:= ""	//parametro do qr-code - chave de acesso
	Local c_nVersao	:= ""	//parametro do qr-code - versao do qr-code
	Local c_tpAmb	:= ""	//parametro do qr-code - ambiente
	Local c_cDest	:= ""	//parametro do qr-code - id do destinatario (cpf/cnpj/idestrangeiro)
	Local c_dhEmi	:= ""	//parametro do qr-code - data de emissao
	Local c_vNF		:= ""	//parametro do qr-code - valor da NF
	Local c_vICMS	:= ""	//parametro do qr-code - valor do ICMS
	Local c_digVal	:= ""	//parametro do qr-code - digest value
	Local c_cHashQRC:= ""	//parametro do qr-code - hash do qr-code
	Local c_idToken	:= AllTrim( SuperGetMV("MV_NFCEIDT",,"") )
	Local cCSC		:= AllTrim( SuperGetMV("MV_NFCETOK",,"") )
	Local cXMLToSign:= ""
	Local cURLQRCode:= ""	//URL para consulta atraves do QR-Code
	Local oXML

	Default cXML	:= ""	//XML da venda
	Default cXMLSig := ""	//XML assinado pelo TSS

//instancia um objeto da classe TXML Manager
	oXML := TXMLManager():New()

//executa o PARSE na string XML
	lRetAux := oXML:Parse( cXML )
	If !lRetAux
		If !Empty( oXML:Error() )
			LjGrvLog( SL1->L1_NUM, "ERRO AO EXECUTAR O METODO PARSE: ", oXML:Error() )
		ElseIf !Empty( oXML:Warning() )
			LjGrvLog( SL1->L1_NUM, "AVISO AO EXECUTAR O METODO PARSE: ", oXML:Warning() )
		EndIf
	EndIf

//registramos o NAMESPACE do arquivo XML
	If lRetAux
		lRetAux := oXML:XPathRegisterNS( "ns", "http://www.portalfiscal.inf.br/nfe" )
		If !lRetAux
			LjGrvLog( SL1->L1_NUM, "ERRO AO REGISTRAR O NAMESPACE: ", oXML:Error() )
		EndIf
	EndIf

/*
	 Parametros da URL do QR Code
*/
// Chave de Acesso da NFC-e
	If lRetAux
		c_chNFe := oXML:XPathGetAtt( "/ns:NFe/ns:infNFe", "Id" )
		If Empty(c_chNFe)
			lRetAux := .F.
			LjGrvLog( SL1->L1_NUM, "Nใo foi possํvel obter o atributo Id" )
		Else
			c_chNFe := "chNFe=" + StrTran(c_chNFe, "NFe")
		EndIf
	EndIf

// Versใo do QR-Code
	c_nVersao := "&nVersao=100"

// Identifica็ใo do Ambiente (1–Produ็ใo ou 2–Homologa็ใo) e da URL do QR-Code
	If lRetAux
		c_tpAmb := oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:ide/ns:tpAmb" )
		If Empty(c_tpAmb)
			lRetAux := .F.
			LjGrvLog( SL1->L1_NUM, "Nใo foi possํvel obter o valor da tag tpAmb" )
		Else
			cURLQRCode := LjNFCeURL(c_tpAmb)
			c_tpAmb := "&tpAmb=" + c_tpAmb
		EndIf
	EndIf

// Documento de Identifica็ใo do Consumidor (CNPJ/CPF/ID Estrangeiro)
// Na hip๓tese do CONSUMIDOR NAO SE IDENTIFICAR, nใo existirแ o parโmetro cDest no qr-code
	If lRetAux
		If oXML:XPathHasNode( "/ns:NFe/ns:infNFe/ns:dest/ns:CPF" )
			c_cDest := "&cDest=" + oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:dest/ns:CPF" )
		ElseIf oXML:XPathHasNode( "/ns:NFe/ns:infNFe/ns:dest/ns:CNPJ" )
			c_cDest := "&cDest=" + oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:dest/ns:CNPJ" )
		ElseIf oXML:XPathHasNode( "ns:NFe/ns:infNFe/ns:dest/ns:idEstrangeiro" )
			c_cDest := "&cDest=" + oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:dest/ns:idEstrangeiro" )
		EndIf
	EndIf

// Data e Hora de Emissใo da NFC-e (em hexadecimal)
	If lRetAux
		c_dhEmi := oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:ide/ns:dhEmi" )
		If Empty(c_dhEmi)
			lRetAux := .F.
			LjGrvLog( SL1->L1_NUM, "Nใo foi possํvel obter o valor da tag dhEmi" )
		Else
			c_dhEmi := "&dhEmi=" + LjASC2Hex(c_dhEmi)
		EndIf
	EndIf

// Valor Total da NFC-e
	If lRetAux
		c_vNF := oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:total/ns:ICMSTot/ns:vNF" )
		If Empty(c_vNF)
			lRetAux := .F.
			LjGrvLog( SL1->L1_NUM, "Nใo foi possํvel obter o valor da tag vNF" )
		Else
			c_vNF := "&vNF=" + c_vNF
		EndIf
	EndIf

// Valor Total ICMS na NFC-e
	If lRetAux
		c_vICMS := oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:total/ns:ICMSTot/ns:vICMS" )
		If Empty(c_vICMS)
			lRetAux := .F.
			LjGrvLog( SL1->L1_NUM, "Nใo foi possํvel obter o valor da tag vICMS" )
		Else
			c_vICMS := "&vICMS=" + c_vICMS
		EndIf
	EndIf

// Digest Value da NFC-e
	If lRetAux
	//obtemos o XML que sera assinado <infNFe>
		cXMLToSign := LjGrupoXML(cXML, "infNFe")
		If Empty(cXMLToSign)
			lRetAux := .F.
			LjGrvLog( SL1->L1_NUM, "Nใo foi possํvel obter o grupo infNFe para gera็ใo do Digest Value" )
		Else
		//obtemos o digest value sobre o grupo infNFe
			c_digVal := LjDigVal(cXML, "infNFe", cXMLtoSign, "xmlns")
			If Empty( c_digVal )
				lRetAux := .F.
				LjGrvLog( SL1->L1_NUM, "Nใo foi possํvel obter o Digest Value" )
			Else
				c_digVal := "&digVal=" + LjASC2Hex(c_digVal)
			EndIf
		EndIf
	EndIf

// Identificador do CSC – C๓digo de Seguran็a do Contribuinte
	If lRetAux
		If Empty(c_idToken) .OR. Len(c_idToken) <> 6
			lRetAux := .F.
			LjGrvLog( SL1->L1_NUM, "Parโmetro MV_NFCEIDT ausente, nใo preenchido ou preenchido incorretamente" )
			Help( ,, "NFCEIDCSC",, "Parโmetro MV_NFCEIDT ausente, nใo preenchido ou preenchido incorretamente", 1, 0 )
		Else
			c_idToken := "&cIdToken=" + c_idToken
		EndIf
	EndIf

//verifica se o CSC esta cadastrado no parametro MV_NFCETOK
	If lRetAux
		If Empty(cCSC)
			lRet := .F.
			LjGrvLog( SL1->L1_NUM, "Parโmetro MV_NFCETOK ausente ou nใo preenchido" )
			Help( ,, "NFCECSC",, "Parโmetro MV_NFCETOK ausente ou nใo preenchido", 1, 0 )
		EndIf
	EndIf

	If lRetAux

	// Codigo Hash(SHA1) dos parametros do QR-Code
		c_cHashQRC := c_chNFe + c_nVersao + c_tpAmb + c_cDest + c_dhEmi + c_vNF + c_vICMS + c_digVal + c_idToken + cCSC
		c_cHashQRC := SHA1( c_cHashQRC )
		c_cHashQRC := "&cHashQRCode=" + Upper( c_cHashQRC )

	//Montamos o link de consulta do qr-code 
		cURLQRCode += c_chNFe
		cURLQRCode += c_nVersao
		cURLQRCode += c_tpAmb
		cURLQRCode += c_cDest
		cURLQRCode += c_dhEmi
		cURLQRCode += c_vNF
		cURLQRCode += c_vICMS
		cURLQRCode += c_digVal
		cURLQRCode += c_idToken
		cURLQRCode += c_cHashQRC

		LjGrvLog( SL1->L1_NUM, "QR-Code gerado pelo ERP: ", cURLQRCode )

	EndIf

//destruimos a variavel do objeto TXML
	oXML := Nil

Return cURLQRCode


//-----------------------------------------------------
/*/{Protheus.doc} LjGrupoXML
Retorna a string XML referente ao grupo (cGrupo)
@param	 cXML - arquivo XML da venda
@param	 cGrupo - grupo do XML que deverแ ser retornado
@author  Varejo
@version P11.8
@since   30/09/2015
@obs	 Essa fun็ใo pode ser removida, caso algum m้todo da classe TXMLManager nos atenda
@return	 cRetXML - XML do grupo (tag)
/*/
//-------------------------------------------------------
Static Function LjGrupoXML(cXML, cGrupo)

	Local cRetXML	:= ""
	Local nAt		:= 0

	Default cXML 	:= ""
	Default cGrupo 	:= ""

	If !Empty(cXML)

	/*	
	OBTEMOS O BLOCO DO XML QUE SERA ASSINADO
		tag: infNFe
		XML: <?xml version='1.0' encoding='UTF-8'?><NFe xmlns='http://www.portalfiscal.inf.br/nfe'><infNFe versao='3.10' Id='NFe'>...</infNFe></NFe>
		retorno: <infNFe versao='3.10' Id='NFe'>...</infNFe>	
	*/
	
	// IDENTIFICAMOS ONDE COMEวA A ABERTURA DA TAG (posicao indicada pelo pipe)
	// <?xml version='1.0' encoding='UTF-8'?><NFe xmlns='http://www.portalfiscal.inf.br/nfe'>|<infNFe...
		nAt := At( "<" + cGrupo, cXML )

	// REMOVEMOS DO XML TUDO QUE ANTECEDE A ABERTURA DA TAG
	// resultado: <infNFe versao='3.10' Id='NFe'>...</infNFe></NFe>
		cRetXML	:= SubStr( cXML, nAt )

	// IDENTIFICAMOS ONDE COMEวA O FECHAMENTO DA TAG (posicao indicada pelo pipe)
	// <infNFe versao='3.10' Id='NFe'>...|</infNFe></NFe>
		nAt := At( "</" + cGrupo + ">", cRetXML )
	
	// OBTEMOS O INICIO E FIM DA TAG
	// resultado: <infNFe versao='3.10' Id='NFe'>...</infNFe>
		cRetXML	:= SubStr( cRetXML, 1, nAt+Len(cGrupo)+2 )
    
	EndIf
	
Return cRetXML


//-----------------------------------------------------
/*/{Protheus.doc} LjDigVal
Calcula e retorna o digest value do XML
@param	 cXML - String XML da venda. Usado somente para obten็ใo do namespace
@param	 cTagtoSign - Tag do grupo a qual recebera o namespace
@param	 cXMLtoSign - String XML a ser assinado
@param	 cNomeNS - Identifica็ao do NameSpace do XML
@author  Varejo
@version P11.8
@since   30/09/2015
@obs	 Essa fun็ใo deve retornar o mesmo valor que sera calculado pelo TSS no momento da assinatura do arquivo XML,
		 para confer๊ncia, verifique a tag <DigestValue> do XML obtido atrav้s do campo SPED050.XML_SIG 
@return	 cDigVal - digest value do XML
/*/
//-------------------------------------------------------
Static Function LjDigVal(cXML, cTagtoSign, cXMLtoSign, cNomeNS)

	Local cDigVal		:= ""	//digest value que sera retornado
	Local cURLNS		:= ""	//URL do namespace que sera obtido no XML da venda
	Local nPos			:= 0
	Local lRetAux		:= .F.	//variavel auxiliar para os metodos da classe TXMLManager
	Local cEVPDigest	:= "EVPDigest"
	Local oXML			:= Nil	//objeto da classe TXMLManager

	Default cXML		:= ""
	Default cTagToSign	:= ""
	Default cXMLtoSign	:= ""
	Default cNomeNS		:= ""

//instancia um objeto da classe TXML Manager
	oXML := TXMLManager():New()

	lRetAux := oXML:Parse( cXML )
	If !lRetAux
		If !Empty( oXML:Error() )
			LjGrvLog( SL1->L1_NUM, "ERRO AO EXECUTAR O METODO PARSE: ", oXML:Error() )
		ElseIf !Empty( oXML:Warning() )
			LjGrvLog( SL1->L1_NUM, "AVISO AO EXECUTAR O METODO PARSE: ", oXML:Warning() )
		EndIf
	EndIf

//obtemos a URL do NameSpace
	aNS := oXML:XPathGetRootNsList()
	nPos := Ascan( aNS, {|x| x[1] == cNomeNS} )
	If nPos > 0
		cURLNS := "'" + AllTrim( aNS[nPos][2] ) + "'"
	Else
		LjGrvLog( SL1->L1_NUM, "NAMESPACE nao encontrado: ", cNomeNS )
	EndIf

/*
ADICIONAMOS O NAMESPACE AO BLOCO DO XML QUE SERA ASSINADO
 	cXMLtoSign	: <infNFe versao='3.10' Id='NFe'>...</infNFe>
 	NameSpace	: xmlns='http://www.portalfiscal.inf.br/nfe'
 	retorno		: <infNFe xmlns='http://www.portalfiscal.inf.br/nfe' versao='3.10' Id='NFe'>...</infNFe>
*/
	cXMLtoSign := StrTran( cXMLtoSign, "<"+cTagtoSign, "<"+cTagtoSign+" "+cNomeNS+"="+cURLNS )

// canonizamos a string XML
	cXMLtoSign := oXML:CanonicalC14N( cXMLtoSign )

/*
	Protegemos a execu็ใo da fun็ใo EVPDigest, pois como o robopatch utiliza a primeira versใo da build para gerar os pacotes,
	esses pacotes podem nใo possuir essa fun็ใo, causando o erro "Invalid Type Function" em tempo de execu็ใo.
	Esse procedimento foi recomendado pela equpe de TEC.
*/
	If ExistFunc(cEVPDigest)
		LjGrvLog( SL1->L1_NUM, "XML para geracao do DigestValue: ", cXMLtoSign )
	
	// obtemos o Digest Value e o encodamos para a Base 64
		cDigVal := &cEVPDigest.(cXMLtoSign, 3/*SHA1*/)
		cDigVal := Encode64( cDigVal )
		LjGrvLog( SL1->L1_NUM, "Digest Value calculado pelo ERP: ", cDigVal )
	Else
		LjGrvLog( SL1->L1_NUM, "Fun็ใo EVPDigest nใo compilada no RPO. Por favor, atualize a build." )
	EndIf

// destroi as variaveis
	aSize(aNS, 0)
	aNS := Nil
	oXML := Nil

Return cDigVal


//-----------------------------------------------------
/*/{Protheus.doc} LjGetMVTSS
Retorna os parametros da tabela SPED000 do TSS de determinada Entidade (IDENT)
@param	 cParametro - Parametro a ser retornado do servidor TSS
@param	 uDefValue - Valor padrใo, valido somente para NFCe enviada pela Lib do perif้rico
@author  Varejo
@version P11.8
@since   30/09/2015
@obs	 Nao utilizamos os parametros do ERP, pois nas situa็๕es em que o TSS entra em contigencia de forma automatica,
		 ele nao atualiza os parametros do ERP, causando divergencia na chave gerada pelo ERP e a chave que ้ gerada pelo TSS.
@return	 aRet - [1](L) retorno de execucao do WS [2](X) valor do parametro
/*/
//-------------------------------------------------------
Function LjGetMVTSS( cParametro, uDefValue )

	Local cURL		:= SuperGetMV("MV_NFCEURL",,"")	//URL do servidor TSS
	Local cIDEnt	:= ""							//IDENT configurado no servidor TSS
	Local cErro		:= ""
	Local aRet		:= {}							//array de duas posicoes: [1] execucao do WS [2] valor do parametro solicitado
	Local aAuxMvTSS := {}
	Local nI		:= 0							//contador
	Local nPos		:= 0
	Local lRetWS	:= .T.							//indica se o m้todo do WS foi executado com sucesso
	Local lContinua	:= .T.							//indica se havera uma nova tentativa de consulta em caso de falhaS
	Local oWS		:= Nil							//objeto do WS
	Local lNFCETESS 	:= STFGetCfg("lNFCeTSS", .T.) //NFCE TSS

	Default cParametro := ""
	Default uDefValue := ""

	lNFCETESS := If(ValType(lNFCETESS) <> "L", .T., lNFCETESS)

// Se for do tipo UNKNOWN(U), significa que ainda nao houve uma consulta ao servidor TSS
	If ValType(aMVTSS) == "U" .and. lNFCETESS

	//retorna o IDENT configurado no servidor TSS
		cIDEnt := LjTSSIDENT("65")

	//se a IDENT foi retornado com sucesso
		If !Empty( cIDEnt )

		//instancia o WS responsavel por retornar as configura็๕es do TSS
			oWS := WSSPEDCfgNFe():New()
	
			oWS:cUSERTOKEN := "TOTVS"
			oWS:_URL := AllTrim(cURL) + "/SPEDCFGNFe.apw"
			oWS:cMODELO	:= "65"
			oWS:oWSENTSGETALLMV:cID := cIDEnt
			oWS:oWSENTSGETALLMV:cSEPARATOR := ''
			oWS:oWSENTSGETALLMV:nTYPESEP := 3	//somente as informacoes de uma entidade serao retornadas
		
			While lContinua
	
			//executa o m้todo do Web Services
				lRetWS := oWS:GetAllMVTSS()
			
			//tratamento para caso de erro de execucao do WS
				If ValType(lRetWS) == "U" .OR. !lRetWS
					lRetWS := .F.
	
					If !Empty( GetWscError(3) )
						cErro := GetWscError(3)	//SOAP Fault Description						
					Else
						cErro := GetWscError(1)	//Resumo do Erro
					EndIf					
				Else
					aAuxMvTSS := aClone( oWS:OWSGETALLMVTSSRESULT:OWSRETGETALLMV[1]:OWSMVSTRUCT:OWSRETMVGETALLMV )
					nLenMvTSS := Len(aAuxMvTSS)

				//iniciamos o array estatico
					aMvTSS := {}

					For nI := 1 to nLenMvTSS
						Aadd( aMvTSS, {aAuxMvTSS[nI]:cMVNAME, aAuxMvTSS[nI]:cMVVALUE} )
					Next
				EndIf
			
				If !lRetWS
				//Se houve falha na execucao do WS E tem interface de usuario, pode-se tentar novamente		
					If !IsBlind()
						nOpcao := Aviso("GetAllMVTSS - Erro ao executar o m้todo", cErro, {"Sim", "Nao"}, 3, "Tentar novamente?")
						If nOpcao == 1
							lContinua := .T.
						Else
							lContinua := .F.
						EndIf
					Else
						lContinua := .F.						
					EndIf
					LjGrvLog( Nil, "GetAllMVTSS - Erro ao executar o m้todo: ", cErro)
				
					If !lContinua
					//destruimos o array estatico
						If ValType( aMvTSS ) == "A"
							aSize( aMvTSS, 0 )
						EndIf
						aMvTSS := Nil
					EndIf
				Else
					lContinua := .F.
				EndIf
		
			EndDo
		
		Else
			lRetWS := .F.
		EndIf
		
	EndIf

/*
Obtemos o valor do parametro solicitado (cParametro),
se nao for solicitado nenhum parametro, nao retornamos nenhum valor
*/
	If lRetWS .AND. !Empty( cParametro ) .and. lNFCETESS

		nPos := Ascan( aMvTSS, {|x| x[1] == cParametro} )
		If nPos > 0
			aRet := { lRetWS, aMvTSS[nPos][2] }
		Else
			cErro := "O parโmetro " + cParametro + " nใo foi retornado da Entidade " + cIDEnt +;
				". Execute a configura็ใo do servidor TSS atrav้s da rotina Controle de Lojas"

			If !isBlind()
				Aviso( "GetAllMVTSS - Parโmetro nใo localizado", cErro, {"OK"}, 3 )
			EndIf
			LjGrvLog(Nil, cErro , aMvTSS)

			aRet := { .F., "" }
		EndIf
	ElseIf !lNFCETESS
		If uDefValue <> NIL
			aRet := { .F., SuperGetMv(cParametro,,uDefValue) }
		Else
			aRet := { .F., SuperGetMv(cParametro) }
		EndIf
	Else
		aRet := { lRetWS, "" }
	EndIf

//destruicao das variaveis
	aSize( aAuxMvTSS, 0)
	aAuxMvTSS := Nil
	oWS := Nil
	
Return aRet

/*
	fun็๕es temporarias - serao removidas futuramente
*/
Function LjNFCeRetr()

	Local aNum			:= {}	//array com os orcamentos que serao retransmitidos
	Local nResposta		:= 2	//resposta default da fun็ใo Pergunta (2-Cancelar)
	Local cSGBD			:= Upper( AllTrim(TcGetDB()) )		//tipo do SGDB
	Local cResultSet	:= GetNextAlias()	//alias do result set
	Local cCondSerie 	:= "% %"			//condicao da query referente ao campo L1_SERIE
	Local cCondChave	:= ""				//condicao da query referente ao campo L1_KEYNFCE
	Local cCondSAT		:= "% %"			//condicao da query referente ao campo L1_SERSAT
	Local cLastQuery	:= ""				//string com a query que serแ executada - para efeito de log
	Local lL1SerSAT		:= SL1->(ColumnPos("L1_SERSAT")) > 0

	nResposta := Aviso( STR0030				,;	//
	STR0031				+;
		CRLF				+;
		CRLF + STR0032		+;
		CRLF + STR0033		+;
		CRLF + STR0034		+;
		CRLF + STR0035		+;
		CRLF + STR0036		,;	//
	{STR0037, STR0038}	,;	//
	3					)	//

// indica que continua a opera็ใo
	If nResposta == 1
	
		If Pergunte("LJNFCERETR",.T.)
	
		//tratamento para Ambiente
			MV_PAR06 := cValToChar(MV_PAR06)
			If MV_PAR06 == "3"			//0-XML da nota fiscal de origem
				MV_PAR06 := "0"
			EndIf
		
		//tratamento para Modalidade
			MV_PAR07 := cValToChar(MV_PAR07)
			If MV_PAR07 == "3"			//0-XML da nota fiscal de origem
				MV_PAR07 := "0"
			ElseIf MV_PAR07 == "2"		//9-Contingencia Offline da NFC-e
				MV_PAR07 := "9"
			EndIf
	
		// condicao para a serie (se a serie nao foi informada nos parametros, trazemos todas as notas)
			If !Empty( MV_PAR01 )
				cCondSerie := "% AND SL1.L1_SERIE = '" + MV_PAR01 + "' %"
			EndIf
		
		//condicao para a chave da NFC-e (verifica se o campo L1_KEYNFCE estแ preechido)
			Do Case
			Case cSGBD $ "MSSQL|SYBASE"
				cCondChave := "% AND (LEN(SL1.L1_KEYNFCE) > 0) %"
			Case cSGBD $ "ORACLE|POSTGRES|MYSQL|DB2|DB2/400|INFORMIX"
				cCondChave := "% AND (LENGTH(TRIM(SL1.L1_KEYNFCE)) > 0) %"
			OtherWise
				cCondChave := "% AND (LEN(SL1.L1_KEYNFCE) > 0) %"
			EndCase
		
		//condicao para nao trazer vendas do tipo SAT (verifica se o campo L1_SERSAT NAO estแ preechido)
			If lL1SerSAT
				Do Case
				Case cSGBD $ "MSSQL|SYBASE"
					cCondSAT := "% AND (LEN(SL1.L1_SERSAT) = 0) %"
				Case cSGBD $ "ORACLE|POSTGRES|MYSQL|DB2|DB2/400|INFORMIX"
					cCondSAT := "% AND (LENGTH(TRIM(SL1.L1_SERSAT)) = 0) %"
				OtherWise
					cCondSAT := "% AND (LEN(SL1.L1_SERSAT) = 0) %"
				EndCase
			EndIf
		
		//obtem o Alias do Result Set
			cResultSet := GetNextAlias()
		
		/*
			Executa a query
		*/
			BEGINSQL Alias cResultSet
	
				column L1_EMISNF as DATE
	
				SELECT
				SL1.L1_FILIAL
				,SL1.L1_NUM
				FROM
				%table:SL1% SL1
				WHERE SL1.%notDel%
				AND SL1.L1_FILIAL = %xFilial:SL1%
				%exp:cCondSerie%
				AND SL1.L1_DOC BETWEEN %exp:MV_PAR02% AND %exp:MV_PAR03%
				AND SL1.L1_EMISNF BETWEEN %exp:MV_PAR04% AND %exp:MV_PAR05%
				AND SL1.L1_TPORC = 'E'
				%exp:cCondChave%
			//notas que estao no processo de cancelamento nao deverao ser retransmitidas				
				AND SL1.L1_SITUA NOT IN ('X0','X1','X2','X3')
				AND SL1.L1_STORC <> 'A'
				%exp:cCondSAT%
	
			ENDSQL

		//obtem a query executada para efeito de log
			cLastQuery := GetLastQuery()[2]
			LjGrvLog(Nil, "Query executada: ", cLastQuery)
		
		//posicionamos no inicio da tabela temporaria
			(cResultSet)->( DbGoTop() )
	
		//obtem os orcamentos que serao reprocessados
			While (cResultSet)->( !EoF() )
				Aadd( aNum, (cResultSet)->L1_NUM )
				(cResultSet)->( DbSkip() )
			EndDo
	
		//fecha a Result Set
			(cResultSet)->( DbCloseArea() )
	
			If Len(aNum) > 0
				Processa( {|| LjRetrNFCe(aNum, MV_PAR06, MV_PAR07) }, STR0030, STR0040, .T. )
			Else
				MsgAlert( STR0039, STR0030 )
			EndIf

		EndIf

	EndIf

Return Nil

//--------------------------------------------------
/*/{Protheus.doc} RmvChrEsp
Remove os caracteres invalidos da string para evitar erro de parser no XML
@param	 cString - String a ser validada
@author  Varejo
@version P11.8
@since   08/12/2015
@return	 cNewStr - String sem os caracteres especiais
/*/
//---------------------------------------------------
Function RmvChrEsp( cString )

	Local cChar		:= ""
	Local cNewStr	:= ""
	Local nSizeStr	:= 0
	Local nI		:= 0

	Default cString := ""

	If ExistFunc("LjRmvChEs")
		cNewString := LjRmvChEs(cString)
	Else
	//transforma em maiuscula e substitui caracteres com acentos
		cString := AllTrim( FwNoAccent(cString) )
	
	//tamanho da string
		nSizeStr := Len( cString )
	
		For nI := 1 to nSizeStr
			cChar := SubStr(cString, nI, 1)
			If cChar $ "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnoprqstuvwxyz0123456789=+-_/*?!,.:;()[]{}|\$<>' "
				cNewStr += cChar
			ElseIf cChar == Chr(13) .OR. cChar == CRLF
				cNewStr += "|"
			ElseIf SubStr(cString, nI-1, 1) == " "	//remove os espa็os a esquerda do caracter especial
				cNewStr := Rtrim(cNewStr)
			EndIf
		Next
	EndIf

Return cNewStr

//---------------------------------------------------
/*/{Protheus.doc} LjRetrNFCe
Remove os caracteres invalidos da string para 
evitar erro de parser no XML

@param1	 aNum 
@param2	 cOpcAmb
@param3	 cOpcMod
@author  Varejo
@version P11.8
@since   08/12/2015
@return	 Nil
/*/
//---------------------------------------------------
Function LjRetrNFCe(aNum, cOpcAmb, cOpcMod)

	Local cDocChv	:= ""	//chave da NFC-e
	Local cXML		:= ""	//XML da NFC-e
	Local cXMLProt	:= ""	//XML com o protocolo da NFC-e (retornado do SEFAZ)
	Local cErro		:= ""	//mensagem de erro da transmissao
	Local c_mod		:= ""	//tag mod (modelo do documento)
	Local c_tpEmis	:= ""	//tag tpEmis (modalidade)
	Local c_tpAmb	:= ""	//tag tpAmb (ambiente)
	Local lRetAux	:= .F.	//variavel de retorno auxiliar
	Local lXMLOk	:= .F.	//indica se conseguiu realizar o parser e obteve o Ambiente e Modalidade da nota original
	Local nRetorno	:= 0	//retorno enviado pelo TSS
	Local nI		:= 0
	Local nNumOrcs	:= 0 	//quantidade de or็amentos que serao processados
	Local nBarra	:= 0	//tamanho da barra de progresso
	Local oXML		:= TXMLManager():New()
	Local aGetMvTSS	:= {}
	Local cMvAmb	:= ""
	Local cMvMod	:= ""

	Default aNum	:= {}
	Default cOpcAmb := "0"	//0-XML origem 1-Producao 2-Homologacao
	Default cOpcMod := "0"	//0-XML origem 1-Normal 9-Contingencia Offline da NFC-e

//habilita o modo Retransmissao
	lRetrNFCe := .T.

// quantidade de orcamentos que serao processados
	nNumOrcs := Len(aNum)

/*	
Se a quantidade for menor que 5, atribuimos 1 a barra de progresso,
pois assim, a barra s๓ serแ incrementada no processamento do ultimo orcamento
*/
	nBarra := nNumOrcs/5
	If nBarra < 1
		nBarra := 1
	EndIf

	/* para que sempre haja a progressao da barra, incrementamos 1 realizamos uma progressao */
	ProcRegua( (nBarra+1) )
	IncProc()

	DbSelectArea("SL1")
	SL1->( DbSetOrder(1) )	//L1_FILIAL + L1_NUM

	DbSelectArea("SF3")
	SF3->( DbSetOrder(1) )	//F3_FILIAL + F3_ENTRADA + F3_NFISCAL + F3_SERIE + F3_CLIEFOR + F3_LOJA

	For nI := 1 to nNumOrcs
	
		If nI%5 == 0 .OR. nI == nNumOrcs
			IncProc()	//incrementa a barra de progresso
		EndIf
	
	//posiciona no or็amento
		lRetAux := SL1->( DbSeek(xFilial("SL1") + aNum[nI]) )
	
	//obtem o arquivo XML da nota original
		lRetAux := LJNFCeGet(@cXML, @cXMLProt)
		If !lRetAux
			LjGrvLog( SL1->L1_NUM, "Erro ao obter o arquivo XML do servidor TSS" )
		Else
			If !Empty(cXMLProt)
				lRetAux := .F.
				LjGrvLog( SL1->L1_NUM, "A nota possui protocolo de autoriza็ใo, por isso nใo serแ retransmitida" )
			Else
				LjGrvLog( SL1->L1_NUM, "XML retornado do TSS", cXML )
			EndIf
		EndIf


		If lRetAux
		/*
			OBTEMOS O XML DA NOTA FISCAL ORIGINAL
		*/

		//executa o PARSE na string XML
			lXMLOk := oXML:Parse( cXML )
			If !lXMLOk
				LjGrvLog( SL1->L1_NUM, "ERRO AO EXECUTAR O METODO PARSE: ", oXML:LastError() )
			EndIf
		
		//registramos o NAMESPACE do arquivo XML
			If lXMLOk
				lXMLOk := oXML:XPathRegisterNS( "ns", "http://www.portalfiscal.inf.br/nfe" )
				If !lXMLOk
					LjGrvLog( SL1->L1_NUM, "ERRO AO REGISTRAR O NAMESPACE: ", oXML:LastError() )
				EndIf
			EndIf

		//obtemos o valor da tag mod (modelo do documento)
			If lXMLOk
				c_mod := oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:ide/ns:mod" )
				If Empty(c_mod) .OR. c_mod <> "65"
					lRetAux := .F.
					LjGrvLog(SL1->L1_NUM, "mod (modelo de documento) nao retornado ou invแlido: ", c_mod)
				EndIf
			EndIf
		
		//obtemos o valor da tag tpEmis (Modalidade) se o parser foi realizado com sucesso
			If lRetAux .AND. lXMLOk
				c_tpEmis := oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:ide/ns:tpEmis" )
				If Empty(c_tpEmis)
					lXMLOk := .F.
					LjGrvLog(SL1->L1_NUM, "tpEmis (modalidade) nใo retornado: ", c_tpEmis)
			//se a Modalidade for diferente de 1-Normal, entao ela deve ser 9-Contingencia Offline da NFC-e
				ElseIf !(c_tpEmis $ "1|9")
					LjGrvLog(SL1->L1_NUM, "tpEmis (modalidade) invแlido, portanto serแ substituido para 9: ", c_tpEmis)
					c_tpEmis := "9"
				EndIf
			EndIf
		
		//obtemos o valor da tag tpAmb (Ambiente) se o parser foi realizado com sucesso
			If lRetAux .AND. lXMLOk
				c_tpAmb := oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:ide/ns:tpAmb" )
				If Empty(c_tpAmb)
					lXMLOk := .F.
					LjGrvLog(SL1->L1_NUM, "tpAmb (ambiente) nใo retornado: ", c_tpAmb)
				EndIf
			EndIf
		EndIf
	
		/*
			Validacao do AMBIENTE e MODALIDADE
		*/
		aGetMvTSS := LjGetMVTSS("MV_AMBNFCE")
		lRetAux	:= aGetMvTSS[1]
		If lRetAux
			cMvAmb := SubStr( aGetMvTSS[2], 1, 1 )
			If cOpcAmb == "0" .AND. c_tpAmb <> cMvAmb
				MsgStop( "O AMBIENTE da NFC-e: [" + c_tpAmb + "] difere do configurado no TSS [" + cMvAmb + "]" )
				LjGrvLog( SL1->L1_NUM, "O AMBIENTE da NFC-e: [" + c_tpAmb + "] difere do configurado no TSS [" + cMvAmb + "]" )
				lRetAux := .F.

			ElseIf cOpcAmb <> cMvAmb
				MsgStop( "O AMBIENTE selecionado: [" + cOpcAmb + "] difere do configurado no TSS [" + cMvAmb + "]")
				LjGrvLog(SL1->L1_NUM, "O AMBIENTE selecionado: " + cOpcAmb + ", difere do configurado no TSS: " + cMvAmb)
				lRetAux := .F.
			EndIf
		EndIf
		
		If lRetAux
			aGetMvTSS := LjGetMVTSS("MV_MODNFCE")
			lRetAux := aGetMvTSS[1]		
			If lRetAux
				cMvMod := SubStr( aGetMvTSS[2], 1, 1 )
				If cMvMod == "2"
					cMvMod := "9"
				EndIf

				// verifica se a UF permite Conting๊ncia Offline
				If cMvMod == "9"
					lRetAux := LjNFCeMod9()
				EndIf

				If lRetAux
					If cOpcMod == "0" .AND. cMvMod <> c_tpEmis
						MsgStop( "A MODALIDADE da NFC-e [" + c_tpEmis + "] difere do configurado no TSS [" + cMvMod + "]" )
						LjGrvLog( SL1->L1_NUM, "A MODALIDADE da NFC-e [" + c_tpEmis + "] difere do configurado no TSS [" + cMvMod + "]" )
						lRetAux := .F.

					ElseIf cMvMod <> cOpcMod
						MsgStop( "A MODALIDADE selecionada [" + cOpcMod + "] difere da configurado no TSS [" + cMvMod + "]" )
						LjGrvLog(SL1->L1_NUM, "A MODALIDADE selecionada [" + cOpcMod + "] difere do configurado no TSS [" + cMvMod + "]" )
						lRetAux := .F.
					EndIf
				EndIf

			EndIf
		EndIf	

		If lRetAux
		/*
			GERACAO DO NOVO XML DA NOTA FISCAL
		*/
		// obtem a chave da NFC-e
			cDocChv := LJChvNFCe()

		// obtem o novo XML
			cXML := LJNFCeXML(cDocChv)
		EndIf
		

		If lRetAux

		/*
			TRANSMISSAO DA NOVA NOTA FISCAL
		*/
		
		//retransmite o XML para o TSS
			nRetorno := LjNFCeEnvia( cXML, Nil, @cErro )
		
			If nRetorno == 1
		
			// ATUALIZA O CAMPO L1_KEYNFCE				
				RecLock("SL1", .F.)
				Replace SL1->L1_KEYNFCE with cDocChv
				SL1->( MsUnlock() )
		
			// ATUALIZA O CAMPO F3_CHVNFE				
				If SF3->( DbSeek(xFilial("SF3") + DtoS(SL1->L1_EMISNF) + SL1->L1_DOC + SL1->L1_SERIE + SL1->L1_CLIENTE + SL1->L1_LOJA) )
					RecLock("SF3", .F.)
					Replace SF3->F3_CHVNFE with cDocChv
					SF3->( MsUnlock() )
				Else
					LjGrvLog( SL1->L1_NUM, "Documento/S้rie nใo localizado na tabela SF3: ", SL1->L1_DOC + "/" + SL1->L1_SERIE )
				EndIf
			Else
				LjGrvLog( SL1->L1_NUM, "Erro ao transmitir a NFC-e: ", cErro )
			EndIf

		EndIf
	
		// Reseta as variaveis estaticas
		LjNFCeClr(1)

	Next

//fecha as tabelas
	SL1->( DbCloseArea() )
	SF3->( DbCloseArea() )

//destroi o objeto
	FreeObj(oXML)
	oXML := Nil

//desabilita o modo Retransmissao
	lRetrNFCe := .F.

Return Nil

//--------------------------------------------------------
/*{Protheus.doc} LjDfRetFrm
Carrega as formas de pagamento padrใo 

@author  Varejo
@version P11.8
@since   27/01/2016
@return	 
*/
//--------------------------------------------------------
Function LjDfRetFrm()
	Local aFormas := {}

//Declaramos as Formas de Pagamento conforme NT2013.005 v1.03           
	Aadd( aFormas, {"Dinheiro         ","01"} )
	Aadd( aFormas, {"Cheque           ","02"} )
	Aadd( aFormas, {"Cartao de Credito","03"} )
	Aadd( aFormas, {"Cartao de Debito ","04"} )
	Aadd( aFormas, {"Credito Loja     ","05"} )
	Aadd( aFormas, {"Vale Alimentacao ","10"} )
	Aadd( aFormas, {"Vale Refeicao    ","11"} )
	Aadd( aFormas, {"Vale Presente    ","12"} )
	Aadd( aFormas, {"Vale Combustivel ","13"} )
	Aadd( aFormas, {"Boleto Bancario  ","15"} )
	Aadd( aFormas, {"Sem Pagamento    ","90"} )
	Aadd( aFormas, {"Outros           ","99"} )

Return aFormas

/*
	FUNCOES REFERENTES AO DANFE VERSAO 3.4
*/
Static Function LjDANFE34(cXML, cXMLProt)

	Local cTexto		:= ""	//conteudo que sera impresso
	Local cXPath		:= ""	//XPath de uma determinada tag
	Local cConteudo 	:= ""	//conteudo de uma determinada tag
	Local c_tpEmis		:= ""	//Modalidade de emissao da NFC-e
	Local c_tpAmb		:= ""	//Ambiente de emissใo da NFC-e
	Local cQRCode		:= ""	//URL do QR-Code que sera impresso no DANFE
	Local cL2ItemPic	:= ""	//Picture do campo L2_ITEM
	Local nConteudo 	:= 0	//conteudo de uma determinada tag convertido para num้rico
	Local nTotItem		:= 0
	Local n_vOutro		:= 0
	Local n_vDesc		:= 0
	Local nI			:= 0
	Local nX			:= 0
	Local nPos			:= 0
	Local nElemento		:= 0	//contador de n๓s do XML (caso um XPath se repita)
	Local aDtHrLocal	:= {}	//array com as informacoes do tempo local [1]DATA [2]HORA [3]TZD
	Local aFormas		:= {}	//[][1] descri็ใo da forma de pagamento [][2] codigo da forma de pagamento(tpPag)
	Local aInfCpl		:= {}
	Local lRet			:= .F.
	Local oXML			:= Nil
	Local oXMLProt		:= Nil

//variaveis de controle para impressao da coluna Descricao na DIVISAO III
	Local cLinha		:= ""	//conteudo da linha que sera impressa na Divisใo III
	Local nLinhaInt		:= 57	//quantidade de caracteres de uma linha inteira
//Local nLinhaRest	:= 41	//distancia entre o inicio da coluna Descri็ใo at้ o final da linha
	Local nIniDesc		:= 01	//indica a posi็ใo inicial da leitura da tag xProd (descri็ใo do produto)
	Local nFimDesc		:= 0
	Local nCodDesc		:= 0	//soma das colunas Codigo + " " + Descricao
	Local lImpDesc		:= .T.	//variavel de controle que verifica se havera mais linhas para impressao da Descri็ใo
	Local aColDiv3		:= {}	//largura das colunas da Divisao III

	Default cXML		:= ""
	Default cXMLProt	:= ""

	If !Empty(cXML)
	//instancia um objeto da classe TXML Manager
		oXML := TXMLManager():New()

	//executa o PARSE na string XML
		lRet := oXML:Parse( cXML )

	//registramos o NAMESPACE do arquivo XML
		If lRet
			lRet := oXML:XPathRegisterNS( "ns", "http://www.portalfiscal.inf.br/nfe" )
			If !lRet
				conout( "ERRO AO REGISTRAR O NAMESPACE: " + oXML:Error() )
			EndIf
		Else
			If !Empty( oXML:Error() )
				conout("ERRO AO EXECUTAR O METODO PARSE: " + oXML:Error() )
			ElseIf !Empty( oXML:Warning() )
				conout("AVISO AO EXECUTAR O METODO PARSE: " + oXML:Warning() )
			EndIf
		EndIf
	EndIf

// O PROTOCOLO DE AUTORIZACAO s๓ existe se a NFC-e foi emitida na modalidade Normal
	If lRet
	
	//obtemos o ambiente da emissao
		c_tpAmb := oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:ide/ns:tpAmb" )

	//obtemos a modalidade de emissao
		c_tpEmis := oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:ide/ns:tpEmis")

		If c_tpEmis == "1"
		//se a modalidade de emissao foi Normal, deve haver o XML com o protocolo de autorizacao
			If !Empty(cXMLProt)
			
			//instancia um objeto da classe TXML Manager
				oXMLProt := TXMLManager():New()

			//executa o PARSE na string XML
				lRet := oXMLProt:Parse( cXMLProt )

			//registramos o NAMESPACE do arquivo XML
				If lRet
					lRet := oXMLProt:XPathRegisterNS( "ns", "http://www.portalfiscal.inf.br/nfe" )
					If !lRet
						conout( "ERRO AO REGISTRAR O NAMESPACE: " + oXMLProt:Error() )
					EndIf
				Else
					If !Empty( oXMLProt:Error() )
						conout("ERRO AO EXECUTAR O METODO PARSE: " + oXMLProt:Error() )
					ElseIf !Empty( oXMLProt:Warning() )
						conout("AVISO AO EXECUTAR O METODO PARSE: " + oXMLProt:Warning() )
					EndIf
				EndIf
			Else
				lRet := .F.
			EndIf
		EndIf
	EndIf

	If lRet

	/*
		DIVISรO I
	*/

		/* Logotipo da empresa*/

		cTexto += TAG_CENTER_INI
		/* Razใo social do Emitente   CNPJ - 99.999.999/9999-99 */
		cConteudo := oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:emit/ns:CNPJ")

		cTexto += oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:emit/ns:xNome")
		cTexto += "   CNPJ - " + Transform(cConteudo, "@R 99.999.999/9999-99")
		cTexto += CRLF

		/* Endere็o Completo, nro, bairro, Municํpio - UF */
		cTexto += oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:emit/ns:enderEmit/ns:xLgr") + ", "
		cTexto += oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:emit/ns:enderEmit/ns:nro") + " "
		cTexto += oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:emit/ns:enderEmit/ns:xCpl") + ", "
		cTexto += oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:emit/ns:enderEmit/ns:xBairro") + ", "
		cTexto += oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:emit/ns:enderEmit/ns:xMun") + " - "
		cTexto += oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:emit/ns:enderEmit/ns:UF")
		cTexto += TAG_CENTER_FIM
		cTexto += CRLF


	/*
		DIVISAO II
	*/
		cTexto += TAG_CENTER_INI
		cTexto += "DOCUMENTO AUXILIAR DA NOTA FISCAL DE CONSUMIDOR ELETRิNICA"
		cTexto += TAG_CENTER_FIM
		cTexto += CRLF


	/*
		DIVISAO III		
	*/
	// to do - verificar se vai ter opcao de DANFE reduzida
		Aadd(aColDiv3, 15)	// Codigo
		Aadd(aColDiv3, 12)	// Descricao
		Aadd(aColDiv3, 05)	// Qtd
		Aadd(aColDiv3, 02)	// Un
		Aadd(aColDiv3, 09)	// VlUnit.
		Aadd(aColDiv3, 09)	// VlTotal
	
	// soma das colunas Codigo + " " + Descricao 
		nCodDesc := aColDiv3[1] + 1 + aColDiv3[2]
	
	//obtemos a Picture do campo SL2->L2_VLRITEM
		cL2ItemPic := "@E " + Right("@E 999,999,999.99", aColDiv3[5])	//X3Picture( 'L2_VLRITEM' )
	
	//Codigo          Descricao      Qtd Un   VlUnit.   VlTotal
	//Codigo          Descricao      Qtd Un Vlr Unit. Vlr Total
	//               |            |     |  |         |         
	//cTexto += "Codigo          Descricao      Qtd Un   VlUnit.   VlTotal"
		cTexto += "Codigo          Descricao      Qtd Un Vlr Unit. Vlr Total"
		cTexto += CRLF

		While .T.
		
			nElemento ++

		//quando um grupo se repete no XML, ele ้ tratado como um array
			cXPath := "/ns:NFe/ns:infNFe/ns:det[" + cValToChar(nElemento) + "]"
			If oXML:XPathHasNode( cXPath )

			// Codigo
				cLinha += PadR( oXML:XPathGetNodeValue(cXPath + "/ns:prod/ns:cProd"), aColDiv3[1] ) + " "

			// Descricao
				cConteudo := oXML:XPathGetNodeValue(cXPath + "/ns:prod/ns:xProd")
				nTamDesc := Len( cConteudo )
			
			/*
				variaveis de controle da impressao da Descricao
			*/
				lImpDesc := .T.
				nIniDesc := 1
				nFimDesc := aColDiv3[2] + aColDiv3[3] + aColDiv3[4] + aColDiv3[5] + aColDiv3[6] + 4 //4x espa็os separadores
			
				While lImpDesc
			
				//agora a linha contem o Codigo e Descricao do produto
					cLinha += SubStr(cConteudo, nIniDesc, nFimDesc)
		
				/*
					Se o tamanho do codigo + descricao do produto ultrapassar a coluna Descricao, 
					entao a impressao das informacoes do item continuara na proxima linha
				*/
					If Len(cLinha) > nCodDesc
		
						cLinha += CRLF
					
					//texto a ser impresso
						cTexto += cLinha
					
					/*
						Controle para a PROXIMA linha
					*/
						cLinha := ""
					
					//subtraimos do tamanho da Descricao, o conteudo ja impresso
						nTamDesc -= nFimDesc
					
					//somamos a posicao inicial a ser lido da Descricao, o conteudo ja impresso
						nIniDesc += nFimDesc
		
						If nTamDesc < 1
						//toda a descricao foi impressa, entao podemos continuar a imprimir as outras informacoes
							nFimDesc := 0
						ElseIf nTamDesc > nCodDesc
						//a descricao restante ultrapassa a coluna Descricao, entao ela usara a linha toda
							nFimDesc := nLinhaInt
						Else
						//a descricao restante somente utilizara as colunas Codigo e Descricao
							nFimDesc := nCodDesc
						EndIf
				
					Else
					//nao sera necessario adicionar uma linha para impressao das outras informacoes dos itens
						lImpDesc := .F.
						cLinha := PadR( cLinha, nCodDesc ) + " "
					EndIf
			
				EndDo
			
			// Qtd - quantidade
				nConteudo := Val( oXML:XPathGetNodeValue(cXPath + "/ns:prod/ns:qCom") )
				cConteudo := cValToChar(nConteudo)
				cLinha += PadL(cConteudo, aColDiv3[3]) + " "

			// Un - unidade de medida
				cLinha += PadL(oXML:XPathGetNodeValue(cXPath + "/ns:prod/ns:uCom"), aColDiv3[4]) + " "

			// VlUnit. - valor unitario
				nConteudo := Val( oXML:XPathGetNodeValue(cXPath + "/ns:prod/ns:vUnCom") )
				cConteudo := Transform(nConteudo, cL2ItemPic) + " "
				cLinha += cConteudo

			// VlTotal - valor total
				nConteudo := Val( oXML:XPathGetNodeValue(cXPath + "/ns:prod/ns:vProd") )
				cConteudo := Transform(nConteudo, '@E 99,999.99')
				cLinha += cConteudo
			
				cTexto += cLinha
				cTexto += CRLF

			//totalizamos a quantidade de itens distintos 
				nTotItem ++
			Else
				nElemento := 0
				Exit
			EndIf
		EndDo


	/*
		DIVISAO IV
	*/
	//to do - criar uma unica funcao para tratar os pagamentos, pois hoje existe duas
	
	//declaramos as Formas de Pagamento conforme NT2013.005 v1.03           
		Aadd( aFormas, {"Dinheiro         ","01"} )
		Aadd( aFormas, {"Cheque           ","02"} )
		Aadd( aFormas, {"Cartใo de Cr้dito","03"} )
		Aadd( aFormas, {"Cartใo de D้bito ","04"} )
		Aadd( aFormas, {"Cr้dito Loja	  ","05"} )
		Aadd( aFormas, {"Vale Alimenta็ใo ","10"} )
		Aadd( aFormas, {"Vale Refei็ใo	  ","11"} )
		Aadd( aFormas, {"Vale Presente	  ","12"} )
		Aadd( aFormas, {"Vale Combustํvel ","13"} )
		Aadd( aFormas, {"Outros           ","99"} )
	
		cTexto += "QTD. TOTAL DE ITENS" + PadL(nTotItem, 38)
		cTexto += CRLF

		nConteudo := Val( oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:total/ns:ICMSTot/ns:vProd") )
		cConteudo := Transform(nConteudo, '@E 999,999,999,999.99')
		cTexto += "VALOR TOTAL R$" + PadL(cConteudo, 43)
		cTexto += CRLF

	// Somente imprime se houver Desconto ou Acr้scimo
		n_vDesc		:= Val( oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:total/ns:ICMSTot/ns:vDesc") )
		n_vOutro	:= Val( oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:total/ns:ICMSTot/ns:vOutro") )

		If (n_vDesc - n_vOutro) <> 0
			cConteudo := Transform( Abs(n_vDesc - n_vOutro), '@E 999,999,999,999.99' )
			If n_vDesc > n_vOutro
				cTexto += "DESCONTOS R$" + PadL(cConteudo, 46)
			ElseIf n_vDesc < n_vOutro
				cTexto += "ACRESCIMOS R$" + PadL(cConteudo, 44)
			EndIf
			cTexto += CRLF

			nConteudo := Val( oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:total/ns:ICMSTot/ns:vNF") )
			cConteudo := Transform(nConteudo, '@E 999,999,999,999.99')
			cTexto += "VALOR A PAGAR R$" + PadL(cConteudo, 41)
			cTexto += CRLF
		EndIf
	
		While .T.
		//incrementamos o contador
			nElemento ++
		
		//quando um XPath se repete no XML, ele ้ tratado como um array
			cXPath := "/ns:NFe/ns:infNFe/ns:pag[" + cValToChar(nElemento) + "]"
			If oXML:XPathHasNode( cXPath )
			
			//obtem o tipo de pagamento (forma de pagamento)
				cConteudo := oXML:XPathGetNodeValue(cXPath + "/ns:tPag")
				nPos := Ascan( aFormas, {|x| x[2] == cConteudo} )
			
			//obtem o valor da forma de pagamento
				nConteudo := Val( oXML:XPathGetNodeValue(cXPath + "/ns:vPag") )
				cConteudo := Transform(nConteudo, '@E 999,999,999,999.99')

				If nPos > 0
					cTexto += aFormas[nPos][1] + PadL(cConteudo,40)
					cTexto += CRLF
				Else
				//se nao achou o tipo de pagamento em aFormas, usamos "Outros"
					cTexto += aFormas[10][1] + PadL(cConteudo,40)
					cTexto += CRLF
				EndIf
			Else
				nElemento := 0
				Exit
			EndIf
		EndDo


	/*
		DIVISรO V
	*/
		If oXML:XPathHasNode( "/ns:NFe/ns:infNFe/ns:infAdic/ns:InfAdFisco" )
			cConteudo := oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:infAdic/ns:InfAdFisco" )
			cTexto += cConteudo
			cTexto += CRLF
		EndIf
	
	//se emitida em CONTINGสNCIA
		If c_tpEmis <> "1"
			cTexto += TAG_CENTER_INI
			cTexto += "EMITIDA EM CONTINGสNCIA"
			cTexto += TAG_CENTER_FIM
			cTexto += CRLF
		EndIf
	
	//se emitida em HOMOLOGAวรO	
		If c_tpAmb  == "2"
			cTexto += TAG_CENTER_INI
			cTexto += "EMITIDA EM AMBIENTE DE HOMOLOGAวรO - SEM VALOR FISCAL"
			cTexto += TAG_CENTER_FIM
			cTexto += CRLF
		EndIf


	/*
		DIVISAO VI
		N๚mero S้rie Emissใo DD/MM/AAAA hh:mm:ss
	*/
		cConteudo := oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:ide/ns:dhEmi")
		aDtHrLocal := LjUTCtoLoc(cConteudo)

		cTexto += TAG_CENTER_INI
		cConteudo := oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:ide/ns:nNF")
		cTexto += "N๚mero " + cConteudo + " "
	
		cConteudo := oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:ide/ns:serie")
		cTexto += "S้rie " + cConteudo + "  "

		cTexto += "Emissใo "
		cTexto += PadL( Day(aDtHrLocal[1]),2,"0" ) + "/"	//DD
		cTexto += PadL( Month(aDtHrLocal[1]),2,"0" ) + "/"	//MM
		cTexto += cValToChar( Year(aDtHrLocal[1]) ) + " "	//AAAA
		cTexto += aDtHrLocal[2]								//hh:mm:ss

	// Se emitida em CONTINGENCIA, deve-se imprimir o texto "Via Consumidor"
	//to do - verificar se haverแ impressใo da segunda via - Via Estabelecimento
	/*
	If c_tpEmis <> "1"
		cTexto += " - Via Consumidor"
	EndIf
	*/
		cTexto += CRLF

		cTexto += "Consulte pela Chave de Acesso em " + LjNFCeURL( c_tpAmb, .T. /*link de consulta pela chave*/ )
		cTexto += CRLF

	// dividimos a chave em 11 blocos, onde cada um tem 4 digitos
		cConteudo := oXML:XPathGetAtt( "/ns:NFe/ns:infNFe", "Id" )
		cConteudo := StrTran(cConteudo, "NFe")
		For nI := 1 to 44 Step 4
			cTexto += SubStr(cConteudo, nI , 4) + " "
		Next
		cTexto += CRLF

	// obtemos o Protocolo de Autorizacao do XML retornado do SEFAZ (se modalidade Normal)
		If c_tpEmis == "1"
			cConteudo := oXMLProt:XPathGetNodeValue("/ns:protNFe/ns:infProt/ns:dhRecbto")
			aDtHrLocal := LjUTCtoLoc(cConteudo)

			/* Protocolo de Autoriza็ใo  DD/MM/AAAA hh:mm:ss */
			cConteudo := oXMLProt:XPathGetNodeValue("/ns:protNFe/ns:infProt/ns:nProt")
			cTexto += "Protocolo Autoriza็ใo " + cConteudo + " "
			cTexto += PadL( Day(aDtHrLocal[1]),2,"0" ) + "/"	//DD
			cTexto += PadL( Month(aDtHrLocal[1]),2,"0" ) + "/"	//MM
			cTexto += cValToChar( Year(aDtHrLocal[1]) ) + " "	//AAAA
			cTexto += aDtHrLocal[2]								//hh:mm:ss
		EndIf
		cTexto += TAG_CENTER_FIM
		cTexto += CRLF


	/*
		DIVISAO VII
	*/
	//to do - devera ser impressa se valor for maior que 10.000 ou a pedido do consumidor
		cTexto += TAG_CENTER_INI
		If oXML:XPathHasNode( "/ns:NFe/ns:infNFe/ns:dest/ns:CPF" )
			cConteudo := oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:dest/ns:CPF" )
			cTexto += "CONSUMIDOR CPF: " + Transform(cConteudo, "@R 999.999.999-99")
		ElseIf oXML:XPathHasNode( "/ns:NFe/ns:infNFe/ns:dest/ns:CNPJ" )
			cConteudo := oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:dest/ns:CNPJ" )
			cTexto += "CONSUMIDOR CNPJ: " + Transform(cConteudo, "@R 99.999.999/9999-99")
		ElseIf oXML:XPathHasNode( "ns:NFe/ns:infNFe/ns:dest/ns:idEstrangeiro" )
			cConteudo := oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:dest/ns:idEstrangeiro" )
			cTexto += "CONSUMIDOR Id. Estrangeiro: " + cConteudo
		Else
			cTexto += "CONSUMIDOR NรO IDENTIFICADO"
		EndIf
		cTexto += CRLF
	
		If oXML:XPathHasNode( "/ns:NFe/ns:infNFe/ns:dest/ns:xNome" )
			cTexto += oXML:XPathGetNodeValue( "/ns:NFe/ns:infNFe/ns:dest/ns:xNome" )
			cTexto += CRLF
		EndIf
	
		If oXML:XPathHasNode( "/ns:NFe/ns:infNFe/ns:dest/ns:enderDest" )
			cTexto += oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:dest/ns:enderDest/ns:xLgr") + ", "
			cTexto += oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:dest/ns:enderDest/ns:nro") + " "
			cTexto += oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:dest/ns:enderDest/ns:xCpl") + ", "
			cTexto += oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:dest/ns:enderDest/ns:xBairro") + ", "
			cTexto += oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:dest/ns:enderDest/ns:xMun") + " - "
			cTexto += oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:dest/ns:enderDest/ns:UF")
			cTexto += CRLF
		EndIf
	
		cTexto += TAG_CENTER_FIM
		cTexto += CRLF


	/*
		DIVISAO VIII
	*/
		cQRCode := LjQRCode_2(cXML, cXMLProt)

		cTexto += TAG_QRCODE_INI
		cTexto += cQRCode
		cTexto += TAG_QRCODE_FIM
		cTexto += CRLF


	/*
		DIVISAO IX
	*/
		If oXML:XPathHasNode( "/ns:NFe/ns:infNFe/ns:infAdic/ns:InfCpl" )
			cConteudo := oXML:XPathGetNodeValue("/ns:NFe/ns:infNFe/ns:infAdic/ns:InfCpl")
		
		//para que haja a quebra de linha durante a impressao, separamos cada linha por |
			aInfCpl := StrToKArr(cConteudo, "|")

			For nI := 1 to Len(aInfCpl)
				cTexto += aInfCpl[nY]
				cTexto += CRLF
			Next
		EndIf

	EndIf

Return cTexto



Static Function LjUTCtoLoc(cDataUTC)

	Local dData			:= Nil
	Local cHoraMin		:= ""
	Local cSegundos		:= ""
	Local cTZD			:= ""
	Local nTZD			:= 0

	Local dDataLocal	:= Nil
	Local cHoraLocal	:= ""
	Local nHoraLocal	:= 0
	Local cTZDLocal		:= ""
	Local nTZDLocal		:= 0

	Local nHoraUTC		:= 0
	Local cGMTByUF		:= ""

	Local aRet			:= {}

	Default cDataUTC 	:= ""

	dData 		:= CtoD( SubStr(cDataUTC,9,2) + "/" + SubStr(cDataUTC,6,2) + "/" + SubStr(cDataUTC,1,4) )
	cHoraMin	:= SubStr( cDataUTC, 12, 05 )	//hora e minuto do horario
	cSegundos	:= SubStr( cDataUTC, 18, 02 )	//segundos do horario
	cTZD		:= SubStr( cDataUTC, 20, 06 )	//TZD do horario
	nTZD		:= Val( cTZD )

/*
	Fuso horario zero (somamos o TZD para obter o fuso horario zero)
*/
	nHoraUTC := SomaHoras( cHoraMin, nTZD*(-1) )

/*
	Fuso horario local
*/
	cGMTByUF := SubStr(FwGMTByUF(), 1, 6)
	cTZDLocal := SuperGetMV("MV_NFCEUTC",,cGMTByUF)
	nTZDLocal := Val(cTZDLocal)
	nHoraLocal := SomaHoras( nHoraUTC, nTZDLocal )

//se o horario for maior que 24 horas, significa que virou o dia
	If nHoraLocal >= 24.00
		nHoraLocal := SubHoras(nHoraLocal, 24.00)
		dDataLocal := dData += 1
	Else
		dDataLocal := dData
	EndIf

// convertemos a hh:mm para o formato Caracter
	cHoraLocal := cValToChar(nHoraLocal)

// tratamos as horas e minutos
	aHoraLocal := StrToKArr(cHoraLocal, ".")
	aHoraLocal[1] := PadL(aHoraLocal[1], 2, "0")	//acrescenta 0 no inicio da hora
	aHoraLocal[2] := PadR(aHoraLocal[2], 2, "0")	//acrescenta 0 no final dos minutos

// transforma no formato hh:mm:ss
	cHoraLocal := aHoraLocal[1] + ":" + aHoraLocal[2] + ":" + cSegundos

	Aadd(aRet, dDataLocal)
	Aadd(aRet, cHoraLocal)
	Aadd(aRet, cTZDLocal)

Return aRet

//------------------------
/*/{Protheus.doc} LjNFCeREmi
Chamada da rotina estแtica LjNFCeEmi
@author  Varejo
@version P11
@since   15/09/2015
@return  lRet	 - indica se houve sucesso na obten็ใo dos parโmetros
/*/
//------------------------

Function LjNFCeREmi()

Return LjNFCeEmi()


//----------------------------------------------------------------
/*/{Protheus.doc} LjDDanfeNFCe
Fun็ใo responsavel em imprimir o DANFE da NFCe nใo transmitida por TSS
@param	 cXml -  XML
@param	 cXmlProt -  Protocolo XML
@author  Varejo
@version P11.8
@since   15/02/2016
@return	 lRet - Sucesso/Erro
/*/
//----------------------------------------------------------------
Static Function LjDDanfeNFCe(cXml, cXmlProt)
	Default cXml := ""
	Default cXmlProt := ""
Return .T.

//----------------------------------------------------------------
/*/{Protheus.doc} LjDNFCeCanc
Fun็ใo responsavel em cancelar a NFCe nใo transmitida por TSS
@param	 cDoc -  XML
@param	 cNumSale -  Numero do Or็amento
@param	 lNFCeTSS -  Transmissใo Por TSS
@param	 cTipoCanc -  Tipo de Cancelamento
@param	 lInutiliza -  Inutiliza็ใo
@author  Varejo
@version P11.8
@since   15/02/2016
@return	 lRet - Sucesso/Erro
/*/
//----------------------------------------------------------------
Function LjDNFCeCanc( cDoc, cNumSale, lNFCeTSS, cTipoCanc, lInutiliza )
	Local nRet 		:= -1 //Retorno da rotina de cancelamento
	Local cSerie 		:= "" //Serie
	Local aArea 		:= GetArea()//WorkArea Atual
	Local cPDV 		:= "" //PDV
	Local cNFCeChv 	:= ""//Chave NFCe
	Local cNFCeProt 	:= "" //Protocolo da NFCe
	Local cNFCeJust 	:= "" //Justificativa da NFCe
	Local lRet 		:= .F. //Retorno
	Local lAberto 	:= .T. //NFCe Aberto
	Local lOnLine 	:= .T. //cancelamento on-line
	local nRet2 		:= 0 //Retorno2
	Local lEmitida	 := .f. //NFCe transmitida

	Default cDoc := ""
	Default cNumSale := ""
	Default lNFCeTSS := .F.
	Default cTipoCanc := ""
	Default lInutiliza := .F.

	LjGrvLog( "DOC: "+cDoc, "Numero " + cNumSale + " TipoCanc " + cTipoCanc  )  //Gera LOG

	cTipoCanc := ""

	If !Empty(cNumSale)
		SL1->(DbSetOrder(1)) //L1_FILIAL + L1_NUM
		If SL1->(Dbseek(xFilial("SL1") + cNumSale))
			cSerie := SL1->L1_SERIE
			cDoc := SL1->L1_DOC
		EndIf
	Else
		cSerie := STFGetStat("SERIE")
		cPDV := STFGetStat("PDV")
		SL1->(DbSetorder(2)) //L1_FILIAL+L1_SERIE+L1_DOC+L1_PDV
		SL1->(Dbseek(xFilial("SL1")  + Padr( cSerie, SL1->(TamSx3("L1_SERIE")[1]))+  Padr( cDoc, SL1->(TamSx3("L1_DOC")[1])) + Padr( cPDV, SL1->(TamSx3("L1_PDV")[1]))))
		cNumSale := SL1->L1_NUM
	EndIf

	If SL1->(Found())
		lOnLine := Left(SL1->L1_SITUA, 2) <> "D1"
		lEmitida := Left(SL1->L1_SITUA, 2) == "TX" .or. Left(SL1->L1_SITUA, 2) == "D8"
		cNFCeChv :=  SL1->L1_KEYNFCE
		If SL1->(ColumnPos("L1_PRONFCE")) > 0
			cNFCeProt := SL1->L1_PRONFCE
		EndIf


		If !lInutiliza .AND. !Empty(cNFCeChv) //Se tiver chave a venda foi fechada
			nRet := STWNFCECanc( lNFCeTSS, @cDoc, @cSerie,cNFCeChv, cNFCeProt,cNFCeJust, lOnLine, lInutiliza  )
		ElseIf lInutiliza
	
	
			If Empty(cDoc)
				cDoc := SL1->L1_DOC
			EndIf
			If Empty(cSerie)
				cSerie := SL1->L1_SERIE
			EndIf
		
			If lEmitida
				nRet := -1
				STFMessage("LjDNFCeCanc", "STOP", STR0045) //"Or็amento transmitido para retaguarda, nใo ้ possํvel inutilizar"
				STFShowmessage( "LjDNFCeCanc")
				Return (nRet == 0)
			ElseIf Empty(cDoc) .OR. Empty(cSerie)
				nRet := -1
				STFMessage("LjDNFCeCanc", "STOP", STR0046) //"Or็amento sem numero e serie de NFCe. Inutiliza็ใo nใo realizada"
				STFShowmessage( "LjDNFCeCanc")
				Return (nRet == 0)
			EndIf
			cNFCeJust := STR0047 //"Inutilizacao por Rejeicao da NFCe"
			nRet := STWNFCeInu( cDoc, , cSerie, cNFCeJust)
		EndIf

		If nRet <> 0
		//Atualiza o status como cancelamento off-line (reenviar)
			If !lInutiliza
				If lOnLine
				
					If lEmitida
						cTipoCanc := "D8" //Reenviar cancelamento (nota enviada)
					Else
						cTipoCanc := "D9" //Reenviar cancelamento (nota NรO enviada)
					EndIf
					Reclock("SL1", .F.)
					SL1->L1_SITUA := cTipoCanc //Reenviar cancelamento (nota emitida)
					SL1->(MsUnLock())
					nRet := 0
				EndIf
			Else
	
				cTipoCanc := "I8" //Reenviar inutiliza็ใo (nota emitida)
				Reclock("SL1", .F.)
				SL1->L1_SITUA := cTipoCanc //Reenviar cancelamento (nota emitida)
				SL1->(MsUnLock())
				nRet := 0
				lInutiliza := .F.
			EndIf
		ElseIf nRet = 0
	
			If !lInutiliza
				If !lOnLine
					If lEmitida
						cTipoCanc := "D7"//Cancelamento offLine (confirmar cancelanento)
					Else
						cTipoCanc := "D7"//Cancelamento offLine (confirmar cancelanento)
					EndIf
				Else
					If lEmitida
						cTipoCanc := "DX" //Cancelamento online (confirmar cancelanento)
					Else
						cTipoCanc := "DC" //Reenviar cancelamento (confirmar cancelanento nota nใo enviada)
					EndIf
				EndIf
	
	
				Reclock("SL1", .F.)
				SL1->L1_SITUA := cTipoCanc //Cancelamento offLine (confirmar cancelanento)
				SL1->(MsUnLock())
			EndIf
		EndIf
		If nRet <> 0
//Torna a verificar o status da NFce
//Caso esteja em aberto, envia o cancelamento, e solicita o numero de serie e doc
			lAberto := STWPrinterStatus('5')  == 7
			cNumSale := ""
		Else
			lAberto := .F.
		EndIf
	Else
		lAberto := STWPrinterStatus('5')  == 7
		cNumSale := ""
	EndIf

	If lAberto
//Nใo localizado o or็amento
//Cancela o ultimo em aberto e deleta a venda
//Nota esta em aberto nใo ้ possํvel inutilizar
		If lInutiliza
			lInutiliza := .F.
		EndIf
		cDoc := space(SL1->(Tamsx3("L1_DOC")[1]))
		cSerie := space(SL1->(Tamsx3("L1_SERIE")[1]))
		nRet := STWNFCECanc( lNFCeTSS, @cDoc, @cSerie,cNFCeChv, cNFCeProt,cNFCeJust, lOnLine, lInutiliza  )
	//Cancelamento realizado
	
		If nRet == -14 .AND. lOnLine
		//Atualiza o status como cancelamento off-line (reenviar)
			nRet2 := nRet
			nRet := 0
			nRet := 0
	
		EndIf
	
		If nRet == 0 .AND. !Empty(cDoc) .AND. !Empty(cSerie)
			cPDV := STFGetStat("PDV")
			SL1->(DbSetorder(2)) //L1_FILIAL+L1_SERIE+L1_DOC+L1_PDV
			If SL1->(Dbseek(xFilial("SL1") + Padr( cDoc, SL1->(TamSx3("L1_DOC")[1])) + cSerie + cPDV))
				cNumSale := SL1->L1_NUM
			EndIf
	
	
			If nRet2 = -14 //OnLine
				If lEmitida
					cTipoCanc := "D8" ////Reenviar cancelamento (nota emitida
				Else
					cTipoCanc := "D9" ////Reenviar cancelamento (nota nใo enviada e emitida)
				EndIf
			Else //nRet = 0
				If !lOnLine
					If lEmitida
						cTipoCanc := "D7"//Cancelamento offLine (confirmar cancelanento)
					Else
						cTipoCanc := "D7"//Cancelamento offLine (confirmar cancelanento)
					EndIf
				Else
					If lEmitida
						cTipoCanc := "DX" //Cancelamento online (confirmar cancelanento)
					Else
						cTipoCanc := "DC" //Reenviar cancelamento (confirmar cancelanento nota nใo enviada)
					EndIf
				EndIf
			EndIf
		
			If SL1->(Found())
				Reclock("SL1", .F.)
				SL1->L1_SITUA := cTipoCanc //Cancelamento offLine (confirmar cancelanento)
				SL1->(MsUnLock())
				LjGrvLog( "DOC: "+cDoc, "Cancela o Cupom na Impressora gravando o status" )  //Gera LOG
			Else
				LjGrvLog( "DOC: "+cDoc, "Cancela o Cupom na Impressora sem gravar o status" )  //Gera LOG
			EndIf
	

		Else
			cNumSale := ""
		EndIf
		
	EndIf

	RestArea(aArea)


	lRet := (nRet == 0)
Return lRet

//----------------------------------------------------------------
/*/{Protheus.doc} LjNFXInfo
Fun็ใo responsavel em retornar informa็๕es do XML
@param	 uData -  Dado
@param	 nInfo -  Codigo da Informa็ใo
@author  Varejo
@version P11.8
@since   15/02/2016
@return	 uRet - Valor da Informa็ใo
/*/
//----------------------------------------------------------------
Function LjNFXInfo(uData, nInfo)
	Local oValue := NIL //Valor

	Local aInfo := { "_NFE:_INFNFE:_IDE:_NNF"					, "_NFE:_INFNFE:_IDE:_SERIE"				, "_NFE:_INFNFE:_DEST:_CPF"					, "_NFE:_INFNFE:_DEST:_XNOME", ;
		"_NFE:_INFNFE:_DEST:_ENDERDEST:_XLGR"	, "_NFE:_INFNFE:_DEST:_ENDERDEST:_NRO"	, "_NFE:_INFNFE:_DEST:_ENDERDEST:_XBAIRRO"	,"_NFE:_INFNFE:_DEST:_ENDERDEST:_CMUN",;
		"_NFE:_INFNFE:_DEST:_ENDERDEST:_XMUN"		, "_NFE:_INFNFE:_DEST:_ENDERDEST:_UF"		, "_NFE:_INFNFE:_DEST:_ENDERDEST:_CEP"		, "_NFE:_INFNFE:_DEST:_CNPJ"					,;
		"_NFE:_INFNFE:_infAdic:_InfCpl"			, "_NFE:_INFNFE:_infAdic:_infAdFisco", "uData:_TPAG", "uData:_VPAG"}
	Local uRet := "" //Retorno
	Local nC := "" //Contador
	
	Default uData := NIL
	Default nInfo := 0

	If nInfo > 0 .and. nInfo <= Len(aInfo)

	
		If Left(aInfo[nInfo], Len("uData")) == "uData" .AND. ValType(uData) == "O"
			oValue := XmlChildEx ( uData, Substr(aInfo[nInfo], Len("uData")+2) )
			If ValType(oValue) == "O"
				uRet := LjNFTrtS(oValue:TEXT)
				oValue := FreeObj(oValue)
			EndIf
	
		Else
			If Type("oXML:"+aInfo[nInfo]) <> "U"
				uRet := LjNFTrtS( &("oXML:"+aInfo[nInfo]+":TEXT"))
			EndIf
		EndIf
	EndIf

Return uRet
//----------------------------------------------------------------
/*/{Protheus.doc} LjNFXObj
Fun็ใo responsavel em retornar informa็๕es do XML em objeto
@param	 nTipo -  Tipo da Informa็ใo
@author  Varejo
@version P11.8
@since   15/02/2016
@return	 aRet - Valor da Informa็ใo
/*/
//----------------------------------------------------------------
Function LjNFXObj(nTipo)
	Local oRet := NIL //Objeto de retorno
	Local aRet := {} //Array de Retorno

	Default nTipo := 0

	Do Case
	Case nTipo == 1 //Itens
		oRet := XmlChildEx ( oXML:_NFE:_INFNFE, "_DET")
	Case nTipo == 2 //XML pagamento
		oRet := XmlChildEx ( oXML:_NFE:_INFNFE, "_PAG")
	EndCase

	If ValType(oRet) <> "A"
		aAdd(aRet, oRet)
	Else
		aRet := aClone(oRet)
	EndIf
Return aRet

//----------------------------------------------------------------
/*/{Protheus.doc} LjNFTrtS
Fun็ใo responsavel em retirar caracteres especiais nใo lido para Lib NFCE
@param	 cTexto -  Texto
@param	lValAll -  Valida Tudo
@author  Varejo
@version P11.8
@since   15/02/2016
@return	 cTexto - Texto convertido
/*/
//----------------------------------------------------------------
Static Function LjNFTrtS(cText,lValAll)
	Local aChar := {{"&", " "}, { '"', ""}, {"'", " "}, {"/", " "}, {"<", " "}, { ">", " "}} //array de String
	Local nC := 0 //Contador
	Local nTam  := Len(aChar) //Tamanho
	

	Default cText := ""
	Default lValAll := .T.
	
	If !lValAll
		aChar := {{"<", " "}, { ">", " "}} //array de String
		nTam  := Len(aChar) //Tamanho		
	EndIf
	
	If Len(cText) > 0 .AND. aScan(aChar, { |c| At(c[1],cText) > 0}) > 0
		For nC := 1 to nTam
			cText := StrTran(cText, aChar[nC, 01], aChar[nC, 02])
		Next nC
	EndIf

Return cText

//----------------------------------------------------------------
/*/{Protheus.doc} LjDCfgNFCE
Fun็ใo responsavel em configurar dados da NFCe Mobile e reiniciar dispositivos
@author  Varejo
@version P11.8
@since   15/02/2016
/*/
//----------------------------------------------------------------
Function LjDCfgNFCE()
	Local cMessage 	:= "" //Mensagem de Retorno
	Local cTipo 		:= ""//Tipo
	Local lRet 		:= .T. //Retorno
	Local oNewTEF 	:= NIL //Objeto TEF para reiniciar o ambiente

	If ExistFunc("STWCfNFCE")

		FWMsgRun( ,{|| lRet := STWCfNFCE(@cMessage, @cTipo)  } , STR0041 , STR0042 )     // 'Aguarde'#"Configurando Dados NFC-e"

		If !Empty(cMessage)
			STFMessage("STWCfNFCE2", cTipo, cMessage )
			STFShowMessage("STWCfNFCE2")
		EndIf
		If lRet
			STWCloseDevice()
			oNewTEF := STBGetTEF()
			FWMsgRun( ,{|| STWOpenDevi(oNewTEF)   } , STR0041 , STR0043)     // 'Aguarde'#"Reiniciando dispositivos"
			
		EndIf
	EndIf

Return


//----------------------------------------------------------------
/*/{Protheus.doc} LJFatorFis
Fun็ใo responsavel em retornar o fator fiscal da venda.
Essa fun็ใo ้ praticamente uma c๓pia da LJ7FATRES. Sua cria็ใo
foi necessแria, jแ que o TOTVS PDV nใo possui o LOJA701C.
@param	 nVlrNaoFis - valor correspondente a parte Nao-Fiscal
@param	 nVlrTotal - valor correspondente ao total da venda
@return	 nFatorFis - fator correspondente a parte Fiscal da venda
@author  Varejo
@version P11.8
@since   24/03/2016
/*/
//------------------------------------------------------------------
Static Function LJFatorFis(nVlrNaoFis, nVlrTotal)

	Local nFatorFis		:= 0	//fator Fiscal(retorno da funcao)
	Local nFatorNFis	:= 0	//fator Nao-Fiscal

	Default nVlrNaoFis	:= 0	//valor Nao-Fiscal
	Default nVlrTotal	:= 0	//valor Total (Fiscal + Nao-Fiscal)

	nFatorNFis := nVlrNaoFis / nVlrTotal
	nFatorFis := 1 - nFatorNFis

Return nFatorFis

//----------------------------------------------------------------
/*/{Protheus.doc} LjTSSIDENT
Retorna o Codigo da Entidade.
@param	 cModelo 	Modelo do Documento Fiscal
@return	 cIDENT		Codigo da Entidade que sera retornado
@author  Varejo
@version P11.8
@since   19/04/2016
/*/
//------------------------------------------------------------------
Static Function LjTSSIDENT(cModelo, lAviso)

	Local cIDENT	:= ""							// Codigo da Entidade que sera retornado
	Local cURL   	:= ""							// URL de conexใo com o TSS
	Local cErro		:= ""							// mensagem de erro do WS
	Local nPos		:= 0
	Local lRetWS	:= .T.							// verifica se o metodo do WS foi executado com sucesso
	Local lTentar	:= .T.
	Local lUsaGesEmp:= IIF( ExistFunc("FWFilialName") .AND. ExistFunc("FWSizeFilial") .AND. FWSizeFilial() > 2, .T., .F. )
	Local lEnvCodEmp:= GetNewPar("MV_ENVCDGE",.F.)
	Local aEndereco	:= {}							// array com Logradouro[C], Numero[N], Numero[C] e Complemento[C]
	Local aTelefone := {}							// array com DDI[N], DDD[N] e Telefone[N]
	Local cFax		:= ""
	Local cNomeFant	:= ""
	Local oWS										// Objeto WS

	Default cModelo		:= "65"	//NFC-e
	Default lAviso		:= .T.

	LjGrvLog ("", "Modelo do Documento"		, cModelo)
	LjGrvLog ("", "Grupo Empresa SM0"		, SM0->M0_CODIGO)
	LjGrvLog( "", "Filial SM0"				, SM0->M0_CODFIL)
	LjGrvLog( "", "Grupo Empresa cEmpAnt"	, cEmpAnt)
	LjGrvLog( "", "Filial cFilAnt"			, cFilAnt)

	If SM0->M0_CODFIL <> CFILANT
		LjGrvLog( "LOJNFCE", "SM0 NรO posicionada conforme CFILANT", SM0->M0_CODFIL )

		If !SM0->( DbSeek(CEMPANT + CFILANT) )		
			LjGrvLog( "LOJNFCE", "NรO foi possํvel posicionar SM0 conforme CFILANT", CFILANT)
		EndIf
	EndIf

//
// verificamos se o IDENT jแ foi obtido
//
	nPos := Ascan( aIDEnt, {|x| x[1] == cModelo} )

// Se nใo achou o modelo de documento no array, precisamos obter sua entidade no TSS
	If nPos == 0

	// tratamento dos parametros do metodo do WS
		If ExistFunc("LjFiGetEnd")
			aEndereco := LjFiGetEnd(SM0->M0_ENDENT, Nil, .T.)	//LOJXFUNB.PRW
			aTelefone := LjFiGetTel(SM0->M0_TEL)
			cFax	  := LjFiGetTel(SM0->M0_FAX)[3]
		Else
			aEndereco := FisGetEnd(SM0->M0_ENDENT) 				//MATA950.PRW
			aTelefone := FisGetTel(SM0->M0_TEL)
			cFax	  := FisGetTel(SM0->M0_FAX)[3]
		EndIf

		If cModelo == "65"
			cURL := SuperGetMV("MV_NFCEURL",,"")
			cNomeFant := Alltrim(SM0->M0_NOME)
		Else
			cURL := SuperGetMV("MV_SPEDURL",,"")
		//futuramente, verificar o impacto de passar essa mesma valida็ใo para NFC-e
			If lUsaGesEmp
				cNomeFant := FWFilialName()
			Else
				cNomeFant := Alltrim(SM0->M0_NOME)
			EndIf
		EndIf
	
	//
	//instancia o Web Services
	//
		oWS := WsSPEDAdm():New()
	
		oWS:_URL 					:= AllTrim(cURL)+"/SPEDADM.apw"
		oWS:cUSERTOKEN				:= "TOTVS"

		oWS:oWSEMPRESA:cCNPJ        := IIF(SM0->M0_TPINSC==2 .Or. Empty(SM0->M0_TPINSC),SM0->M0_CGC,"")
		oWS:oWSEMPRESA:cCPF         := IIF(SM0->M0_TPINSC==3,SM0->M0_CGC,"")
		oWS:oWSEMPRESA:cIE          := SM0->M0_INSC
		oWS:oWSEMPRESA:cIM          := SM0->M0_INSCM
		oWS:oWSEMPRESA:cNOME        := SM0->M0_NOMECOM
		oWS:oWSEMPRESA:cFANTASIA    := cNomeFant
		oWS:oWSEMPRESA:cENDERECO    := aEndereco[1]
		oWS:oWSEMPRESA:cNUM         := aEndereco[3]
		oWS:oWSEMPRESA:cCOMPL       := aEndereco[4]
		oWS:oWSEMPRESA:cUF          := SM0->M0_ESTENT
		oWS:oWSEMPRESA:cCEP         := SM0->M0_CEPENT
		oWS:oWSEMPRESA:cCOD_MUN     := SM0->M0_CODMUN
		oWS:oWSEMPRESA:cCOD_PAIS    := "1058"
		oWS:oWSEMPRESA:cBAIRRO      := SM0->M0_BAIRENT
		oWS:oWSEMPRESA:cMUN         := SM0->M0_CIDENT
		oWS:oWSEMPRESA:cCEP_CP      := Nil
		oWS:oWSEMPRESA:cCP          := Nil
		oWS:oWSEMPRESA:cDDD         := Str(aTelefone[2],3)
		oWS:oWSEMPRESA:cFONE        := AllTrim( Str(aTelefone[3],15) )
		oWS:oWSEMPRESA:cFAX         := AllTrim( Str(cFax,15) )
		oWS:oWSEMPRESA:cEMAIL       := UsrRetMail(RetCodUsr())
		oWS:oWSEMPRESA:cNIRE        := SM0->M0_NIRE
		oWS:oWSEMPRESA:dDTRE        := SM0->M0_DTRE
		oWS:oWSEMPRESA:cNIT         := IIF(SM0->M0_TPINSC==1,SM0->M0_CGC,"")
		oWS:oWSEMPRESA:cINDSITESP   := ""
		oWS:oWSEMPRESA:cID_MATRIZ   := ""
	//exclusivo para NF-e
		If cModelo == "55" .AND. lUsaGesEmp .AND. lEnvCodEmp
			oWS:oWSEMPRESA:CIDEMPRESA:= FwGrpCompany()+FwCodFil()
		EndIf
		oWS:oWSOUTRASINSCRICOES:oWSInscricao := SPEDADM_ARRAYOFSPED_GENERICSTRUCT():New()
	
		LjGrvLog("","Objeto oWS",oWS)
	
	//
	//tratamento do retorno do Web Services
	//
		While lTentar

			lRetWS := oWs:ADMEMPRESAS()

		//tratamento do retorno do WS
			If ValType(lRetWS) == "U"
				lRetWS := .F.
			EndIf

			If lRetWS
				Aadd( aIDEnt, {cModelo, oWS:cADMEMPRESASRESULT} )
				lTentar := .F.	//para sair do While
			Else
			//tratamento para obter o SOAP Fault do Web Services
				If Empty( GetWscError(3) )
					cErro := GetWscError(1)
				Else
					cErro := GetWscError(3)
				EndIf
			
			//se houver interface de usuario, pergunta ao usuario se ele quer tentar novamente
				If !IsBlind()
					If lAviso
						//"NFC-e: Nใo foi possํvel transmitir NFC-e (Capturar C๓digo Entidade)" ## //"SIM" ## //NรO ## //"Deseja tentar novamente?"
						If Aviso("Nao foi possํvel obter o c๓digo da Entidade", cErro, {STR0017,STR0018}, 3, STR0016) == 2
							lTentar := .F.	//usuแrio escolheu nใo tentar novamente
						EndIf
					EndIf
				Else
					lTentar := .F.
					conout( "Nao foi possivel obter o c๓digo da Entidade", cErro)	//"NFC-e: Nใo foi possํvel transmitir NFC-e (Capturar C๓digo Entidade)"
					Help( ,, "NFCETSS",, "Nao foi possivel obter o c๓digo da Entidade" + cErro, 1, 0 )
				EndIf
			EndIf
		EndDo

	EndIf

//
// Obtemos o codigo da entidade (SPED001.IDENT) de acordo com o modelo de documento (55 NF-e ou 65 NFC-e)
//
	If lRetWS
	// se acabou de obter o IDENT, procuramos sua posi็ใo no array estatico
		If nPos == 0
			nPos := Ascan( aIDEnt, {|x| x[1] == cModelo} )
			LjGrvLog("","aIDEnt (Entidades Carregadas)", aIDEnt)
		EndIf

		If nPos > 0
			cIDENT := aIDEnt[nPos][2]
		EndIf
	EndIf

	LjGrvLog("","Entidade Retornada", cIDENT)
	
Return cIDENT

//----------------------------------------------------------------
/*/{Protheus.doc} LjEnviaNFe
Realiza a transmissao NF-e de saida.
@param	 cSerie 	Serie da nota
@param	 cNota	 	Numeo da nota
@return	 aRet
@author  Varejo
@version P11.8
@since   19/04/2016
/*/
//------------------------------------------------------------------
Function LjEnviaNFe(cSerie, cNota, cCliente, cLoja)

Local cRetorno		:= ""	//mensagem de retorno
Local cIDEnt		:= ""
Local cAmbiente		:= ""
Local cModalidade	:= ""
Local cVersao		:= ""
Local lRetorno		:= .F.
Local lEnd			:= .F.
Local aRet 			:= {} 	//Retorno da funcao
Local aArea			:= GetArea()
Local aSF2Area		:= SF2->( GetArea() )

Default cSerie		:= ""
Default cNota		:= ""
Default cCliente	:= ""
Default cLoja		:= ""

Private bFiltraBrw	:= {||}	//usado por compatibilidade por causa do fonte SPEDNFE.PRX

MV_PAR01 := cSerie
MV_PAR02 := cNota
MV_PAR03 := cNota

//---------------------------
// Obtem o codigo da entidade
//---------------------------
cIDEnt := LjTSSIDEnt("55")
If !Empty(cIDEnt)

	//------------------------------------
	// Obtem os parametros do servidor TSS
	//------------------------------------		
	//carregamos o array estatico com os parametros do TSS
	If LjCfgTSS("55")[1]
		cAmbiente	:= LjCfgTSS("55", "AMB")[2]
		cModalidade := LjCfgTSS("55", "MOD")[2]
		cVersao		:= LjCfgTSS("55", "VER")[2]

		//------------------------------
		// Realiza a transmissใo da NF-e
		//------------------------------
		conout( "[IDENT: " + cIDEnt+"] - Iniciando transmissao NF-e de saida! - " + Time() )

		cRetorno := SpedNFeTrf(	"SF2"	, cSerie	, cNota			, cNota		,;
								cIDEnt	, cAmbiente	, cModalidade	, cVersao	,;
								@lEnd	, .F.		, .F.						)

		lRetorno := .T.

		conout( "[IDENT: " + cIDEnt+"] - Transmissao da NF-e de saida finalizada! - " + Time() )
		/*
		3 ULTIMOS PARAMETROS:
			lEnd - parametro nใo utilizado no SPEDNFeTrf
			lCte
			lAuto
		*/
	Else
		cRetorno += "Nใo foi possํvel obter o valor dos parโmetros do TSS." + CRLF
		cRetorno += "Por favor, realize a transmissใo atrav้s do M๓dulo FATURAMENTO." + CRLF
	EndIf
Else
	cRetorno += "Nใo foi possํvel obter o C๓digo da Entidade (IDENT) do servidor TSS." + CRLF
	cRetorno += "Por favor, realize a transmissใo atrav้s do M๓dulo FATURAMENTO." + CRLF
EndIf



//destroi o array para melhor gerenciamento de memoria
aSize(aIDEnt	, 0)
aSize(aMVTSS2	, 0)

//restaura as areas
RestArea(aSF2Area)
RestArea(aArea)

aRet := {lRetorno,cRetorno}

Return aRet

//----------------------------------------------------------------
/*/{Protheus.doc} LjCfgTSS
@param	 cModelo 	Modelo do Documento Fiscal
@param	 cParametro
@return	 aRet
@author  Varejo
@version P11.8
@since   19/04/2016
/*/
//------------------------------------------------------------------
Static Function LjCfgTSS( cModelo, cParametro )

	Local cURL		:= ""			//URL do servidor TSS
	Local nI		:= 0			//contador
	Local lRetWS	:= .T.			//indica se o m้todo do WS foi executado com sucesso
	Local oWs		:= Nil			//objeto do WS
	Local cErro		:= ""
	Local nPos		:= 0
	Local nPosAux	:= 0
	Local nOpcao	:= 0
	Local aAuxMVTSS := {}
	Local aRet		:= {}
	Local cIDEnt	:= ""

	Default cModelo		:= "65"		//NFC-e
	Default cParametro	:= ""

//
// verificamos se jแ hแ parametros para o modelo de documento solicitado
//
	nPos := Ascan( aMVTSS2, {|x| x[1] == cModelo} )

// Se nใo achou o modelo de documento no array, precisamos obter esse parametros do TSS
	If nPos == 0

	// Parametros que serao recuperados da SPED000
		Aadd( aAuxMVTSS, {"AMB", Nil} )
		Aadd( aAuxMVTSS, {"MOD", Nil} )
		Aadd( aAuxMVTSS, {"VER", Nil} )

	//retorna o IDENT configurado no servidor TSS
		If cModelo == "65"
			cURL := SuperGetMV("MV_NFCEURL",,"")
		ElseIf cModelo == "55"
			cURL := SuperGetMV("MV_SPEDURL",,"")
		EndIf

	// Obtemos o IDENT da tabela SPED001 do TSS
		cIDEnt := LjTSSIDENT(cModelo)	//LjNFCeIDEnt()

		If !Empty(cIDEnt)
		//instancia o WS responsavel por retornar as configura็๕es do TSS
			oWS := WSSPEDCfgNFe():New()

			oWS:cUSERTOKEN	:= "TOTVS"
			oWS:cID_ENT		:= cIDEnt
			oWS:_URL		:= AllTrim(cURL)+"/SPEDCFGNFe.apw"
			oWS:cModelo		:= cModelo

			For nI := 1 to Len(aAuxMVTSS)

				Do Case
				// retorna o AMBIENTE
				Case aAuxMVTSS[nI][1] == "AMB"
					oWS:nAmbiente	:= 0
					lRetWS 			:= oWS:CFGAMBIENTE()
					aAuxMVTSS[nI][2]:= oWS:cCfgAmbienteResult

				//retorna a MODALIDADE
				Case aAuxMVTSS[nI][1] == "MOD"
					oWS:nModalidade	:= 0
					lRetWS 			:= oWS:CFGModalidade()
					aAuxMVTSS[nI][2]:= oWS:cCfgModalidadeResult

				// retorna a VERSรO
				Case aAuxMVTSS[nI][1] == "VER"
					oWS:cVersao		:= "0.00"
					lRetWS 			:= oWS:CFGVersao()
					aAuxMVTSS[nI][2]:= oWS:cCfgVersaoResult
				EndCase
			
			//
			//tratamento para caso de erro de execucao do WS
			//
				If ValType(lRetWS) == "U" .OR. !lRetWS
					lRetWS := .F.
	
					If !Empty( GetWscError(3) )
						cErro := GetWscError(3)	//SOAP Fault Description
					Else
						cErro := GetWscError(1)	//Resumo do Erro
					EndIf
				
				// se hแ interface de usuario, pode-se tentar novamente	
					If !IsBlind()
						nOpcao := Aviso("GetAllMVTSS - Erro ao executar o m้todo", cErro, {"Sim", "Nao"}, 3, "Tentar novamente?")
					Else
					// caso contrแrio, jแ atribuimos a resposta "Nใo" 					
						nOpcao := 2
					EndIf
	
					If nOpcao == 1
					//voltamos o contador, pois obteremos todos os parametros novamente
						nI := 0
					Else
					//sai do loop
						Exit
					EndIf
				EndIf

			Next
		
		//
		// se obteve os parametros com sucesso, alimentamos o array estatico aMVTSS2
		//
			If lRetWS
			//adiciona o modelo de documento (NF-e ou NFC-e) ao array estatico
				Aadd( aMVTSS2, {cModelo, {}} )
			
			//busca pelo modelo adicionado anteriormente (necessario, pois pode haver outro modelo no array)
				nPos := aScan( aMVTSS2, {|x| x[1] == cModelo} )
			
			//descarrega os parametros e seus respectivos valores
				For nI := 1 to Len(aAuxMVTSS)
					Aadd( aMVTSS2[nPos][2], {aAuxMVTSS[nI][1], aAuxMVTSS[nI][2]} )
				Next
			Else
			//resetamos o array estatico
				aSize(aMvTSS2, 0)
				LjGrvLog( Nil, "GetAllMVTSS - Erro ao executar o m้todo: ", cErro)
			EndIf

		Else
			lRetWS := .F.	//erro ao obter o c๓digo da Entidade
		EndIf

	EndIf

//
// Obtemos o valor do parametro solicitado(cParametro) de acordo com o modelo de documento (55 NF-e ou 65 NFC-e)
// * se nao for solicitado nenhum parametro, somente carrega o array estatico
//
	If lRetWS
	// se acabou de carregar os parametros, procuramos o modelo no array estatico
		If nPos == 0
			nPos := Ascan( aMVTSS2, {|x| x[1] == cModelo} )
		EndIf

	// procuramos o valor do parametro de acordo com o modelo de documento
		nPosAux := Ascan( aMVTSS2[nPos][2], {|x| x[1] == cParametro} )
		If nPosAux > 0
			aRet := { lRetWS, aMvTSS2[nPos][2][nPosAux][2] }
		Else
		//nao achou o parametro no array estatico
			aRet := { lRetWS, Nil }
		EndIf
	Else
	//nao foi possivel obter os parametros
		aRet := { lRetWS, Nil }
	EndIf

Return aRet

//----------------------------------------------------------------
/*/{Protheus.doc} LjNFCePrtC
Impressao do comprovante de solicitacao de cancelamento da NFC-e.
Imprime um simples comprovante de Solicitacao de Cancelamento da NFC-e.
@param	 cPDV 		Numero do PDV
@param	 cDOC		Numero do Documento
@param	 cSerie		Numero de Serie do Documento
@param	 dData		Data da solicitacao do Cancelamento
@param	 cHora		Hora da solicitacao do Cancelamento
@return	 nRet		nRet = 0 (Sucesso na impressao);  nRet <> 0 (erro na impressao)
@author  Varejo
@version P11.8
@since   24/05/2016
/*/
//------------------------------------------------------------------
Function LjNFCePrtC(cPDV, cDoc, cSerie, dData, cHora)
	Local nRet 			:= 0
	Local nSaltoLn		:= SuperGetMV("MV_FTTEFLI",, 1)		// Linha pula entre comprovante
	Local lGuil			:= SuperGetMV("MV_FTTEFGU",, .T.)	// Ativa guilhotina
	Local lCondensa		:= SuperGetMV("MV_LJCONDE",,.F.)
	Local cCrLf			:= Chr(10)
	Local cTagCondIni	:= Iif(lCondensa, TAG_CONDEN_INI , "")
	Local cTagCondFim	:= IIf(lCondensa, TAG_CONDEN_FIM , "")
	Local cTracejado 	:= IIf(lCondensa, "--------------------------------------------------------", "-------------------------------")
	Local cLinha		:= TAG_CENTER_INI + cTagCondIni + cTracejado + cTagCondFim + TAG_CENTER_FIM + cCrLf
	Local cTexto 		:= ""
	Local nX 			:= 0
	Local lPOS 			:= ExistFunc("STFIsPOS") .AND. STFIsPOS() //Pos?

	Default dData 	:= DToC(dDatabase)
	Default cHora	:= Time()

//-------------------------
// Dados da empresa
//-------------------------
	cTexto += cTagCondIni + AllTrim(SM0->M0_NOMECOM) + cCrLf 						//Denomina็ใo
	cTexto += AllTrim("CNPJ:" + SM0->M0_CGC + " / IE:" + SM0->M0_INSC) + cCrLf		//CNPJ //Inscri็ใo Estadual
	cTexto += AllTrim(SM0->M0_ENDENT) + ;											//Endereco
	AllTrim(SM0->M0_BAIRENT) + "," + ;
		AllTrim(SM0->M0_CIDENT) + ", " + ;
		AllTrim(SM0->M0_ESTENT) + cTagCondFim + cCrLf
	cTexto += cLinha

//-------------------------
// Cabecalho do Comprovante
//-------------------------
	cTexto += TAG_CENTER_INI + cTagCondIni + "NFC-e" + cTagCondFim + TAG_CENTER_FIM + cCrLf
	cTexto += TAG_CENTER_INI + cTagCondIni + "SOLICITACAO DE CANCELAMENTO" + cTagCondFim + TAG_CENTER_FIM + cCrLf
	cTexto += cLinha

//-------------------------
// Corpo do Comprovante
//-------------------------		
	cTexto += "PDV: " + PadR(cPDV,4) + "      Data: " + DToC(dData) + " Hora: " + cHora + cCrLf + cCrLf
	cTexto += "Enviada a solicita็ใo de cancelamento de NFC-e."+ cCrLf + cCrLf
	cTexto += "Numero: " + cDoc + " / Serie: " + cSerie + cCrLf + cCrLf
	cTexto += cLinha

//Salta linha extra
	For nX := 1 to nSaltoLn
		cTexto += cCrLf
	Next nX

	If lGuil
		cTexto += TAG_GUIL_INI+TAG_GUIL_FIM		//Corte de Papel
	EndIf

	If !lPOS
		nRet := INFTexto(cTexto)  //Envia comando para a Impressora Nao-Fiscal
	Else
		nRet := STWPrintTextNotFiscal(cTexto)
	Endif

	If nRet <> 0
		MsgStop("Ocorreu problema na impressใo do comprovante de Solicita็ใo de Cancelamento da NFC-e: " + cDoc + " / Serie: " + cSerie)
	EndIf

Return nRet

//----------------------------------------------------------------
/*/{Protheus.doc} LjNFCeReImp
Realiza reimpressao NFCE TOTVS PDV
@param	 
@return 
@author  Varejo
@version P11.8
@since   31/05/2016
/*/
//------------------------------------------------------------------
Function LjNFCeReImp()

	Local lPOS 			:= ExistFunc("STFIsPOS") .AND. STFIsPOS() //Pos?
	Local cLastFilial 	:= ""
	Local cLastNum	 	:= ""
	Local cLastSitua	 	:= ""
	Local cXml	 			:= ""
	Local cXmlProt	 	:= ""
	Local lRet	 			:= .F.
	Local cKeyNFCE		:= ""
	Local aRetAux			:= {}

	If lPOS
		cLastFilial 	:= STDCSLastSale("L1_FILIAl")
		cLastNum 		:= STDCSLastSale("L1_NUM")
		cLastSitua 		:= STDCSLastSale("L1_SITUA")
		cKeyNFCE 		:= STDCSLastSale("L1_KEYNFCE")
	
		If AllTrim(cLastSitua) $ "TX|00" .And. !Empty(cKeyNFCE)
			DbSelectArea("SL1")
			SL1->( DbSetOrder(1) )     // L1_FILIAL + L1_NUM
		
			If 	SL1->( DbSeek(cLastFilial+cLastNum) )
				lRet := IIF( LjNFCeGet( @cXml, @cXmlProt ),.T.,.F. )
			EndIf
		
			If lRet .And. ExistFunc("U_LjRDnfNfce") //Tivemos problema devido ao IXBLOG, portanto chame como U_XXX
				aRetAux := U_LjRDnfNfce( cXML, cXMLProt, cKeyNFCE, .T. )
				If Len(aRetAux) > 0
					If ValType(aRetAux[1]) <> "L"
						aRetAux[1] = .T.
					EndIf
					lRet := aRetAux[1]
				Else
					lRet := .F.
				EndIf
			ElseIf lRet
			//Imprime a DANFE PADRAO
				LjNFCeDANFE( cXml, cXmlProt, Nil, .T. )
			EndIf
		Else
			STFMessage(ProcName(), "STOP", 	"Nใo foi possํvel a reimpressใo - NFCe nใo finalizada ou com erro.") //"Falha ao imprimir texto"
			STFShowMessage(ProcName(), "STOP", "Nใo foi possํvel a reimpressใo - NFCe nใo finalizada ou com erro.")//"Falha ao imprimir texto"
			lRet := .F.
		EndIf
	
	EndIf

Return lRet


//----------------------------------------------------------
/*/{Protheus.doc} LjRetTBand
Retorna o c๓digo da bandeira usada na tag <tBand> no XML da
NFC-e para identificar a bandeira utilizada em uma venda TEF
@param	cBandeira - descri็ใo da bandeira	 
@return c_tBand - codigo da bandeira utilizada pelo SEFAZ
@author  Varejo
@version P11.8
@since   24/06/2016
/*/
//----------------------------------------------------------
Static Function LjRetTBand(cBandeira)

	Local c_tBand		:= ""	//codigo da bandeira utilizada pelo SEFAZ

	Default cBandeira	:= ""

	cBandeira := AllTrim( cBandeira )

	Do Case
	Case ( ("VISA" $ cBandeira) .OR. ("ELECTRON" $ cBandeira) )
		c_tBand := "01"
	Case ( ("MAESTRO" $ cBandeira) .OR. ("MASTERCARD" $ cBandeira) )
		c_tBand := "02"
	Case ( ("AMEX" $ cBandeira) .OR. ("EXPRESS" $ cBandeira) )
		c_tBand := "03"
	Case ("SOROCRED" $ cBandeira)
		c_tBand := "03"
	Otherwise
		c_tBand := "99"
	EndCase

Return c_tBand

//----------------------------------------------------------
/*/{Protheus.doc} LjAskImp
Pergunta se deseja tentar imprimir novamente caso ocorra algum erro durante a impressao.

@type function

@author  Varejo
@version P11.8
@since   24/06/2016

@param	nRetImp Retorno anterior da impresora	 
@return lRet - Retorna .T. se deve tentar imprimir novamente.
/*/
//----------------------------------------------------------
Function LjAskImp(nRetImp, lMsgAlert)
Local lRet 			:= .T.
Local lTenta 		:= .T.
Local lPOS 			:= STFIsPOS() //Pos?
Local nHdlECF		:= -1
Local cImpressora	:= LjGetStation("IMPFISC")
local cPorta		:= LjGetStation("PORTIF")
Local nContPerg		:= 1

Default lMsgAlert 	:= .T.

If nRetImp <> 0 .And. nRetImp <> 999
	
	If lMsgAlert
		MsgInfo(STR0048 + " " + STR0052; // "Ocorreu algum problema durante a impressใo. Serแ realizado 2 tentativas de comunica็ใo!"
		+ Chr(10)+Chr(13) + STR0053, STR0003) //"Verifique se a impressora esta LIGADA." ### "Aten็ใo"

		If INFTexto(".") <> 0 // Verifica se a impressora voltou a responder apos a msg acima 
			//Fecha a comunicacao com a impressora.
			INFFechar()
			
			While lTenta .And. nContPerg <= 3
			
				// Mesmo com parametro MV_NFCEIMP configurado para o Front ele nao foi implementado
				If nContPerg == 3
					MsgInfo(STR0055, STR0003) //"NFCE TRANSMITIDA COM SUCESSO!" ### Aten็ใo

					MsgInfo(STR0056+ Chr(10)+Chr(13) +; // "******************************************"
				 			 STR0057+ Chr(10)+Chr(13) +; // "ATENวรO: DESLIGUE E LIGUE A IMPRESSORA!"
				 	        STR0056) 						 // "******************************************"				
				EndIf
				
				//Abre a comunicacao com a impressora.
				LjMsgRun( STR0050,, { || nHdlECF := INFAbrir( cImpressora, cPorta ) } ) //"Aguarde. Comunicando com a Impressora Nใo Fiscal..."				
				
				If nHdlECF == -1
					If nContPerg <= 2
						MsgInfo(STR0051 + cImpressora; // "Nใo foi possํvel estabelecer comunica็ใo com a Impressora:"
						+ Chr(10)+Chr(13) + STR0054, STR0003) // "SERม REALIZADO NOVA TENTATIVA DE COMUNICAวรO." ### Aten็ใo
					EndIf
					lTenta := .T.
					lRet 	:= .F.
				Else
					lTenta := .F.
					lRet 	:= .T.
				EndIf
				
				// Atualiza contador
				nContPerg := nContPerg + 1
			End		
		EndIf		
	EndIf	
	/*Se ap๓s vแrias tentativas nใo for possํvel a impressใo do cupom (nfce)
	orientamos o operador a reiniciar o PDV. */ 
	If !lRet .And. nHdlECF == -1
		MsgInfo("******************************************"+ Chr(10)+Chr(13) +;
				 "REINICIE O PDV. APำS SERม NECESSมRIO"+ Chr(10)+Chr(13) +;
				 "UTILIZAR A ROTINA DE REIMPRIMIR NFC-E."+ Chr(10)+Chr(13) +;
				 "(F12+34) PARA REIMPRESSรO DO CUPOM." + Chr(10)+Chr(13) +; 
				 "******************************************", STR0003)
	EndIf	

EndIf
	
Return lRet


//----------------------------------------------------------
/*/{Protheus.doc} LjXMLC2O
Converte um XML no formato string para um objeto da classe TXMLManager

@type function

@author  Varejo
@version P11.8
@since   29/08/2016

@param	cXML XML no formato string que serแ convertido	 
@param	cAliasNS alias do NameSpace que serแ utilizado para extrair os n๓s e atributos do XML
@param	cNS NameSpace que sera utilizado para registro
@return aRet [1]indica se o Parser foi realizado com sucesso [2]objeto TXMLManager
/*/
//----------------------------------------------------------
Static Function LjXMLC2O(cXML, cAliasNS, cNS)

Local lRetAux		:= .F.
Local aRet			:= {}
Local oXMLAux		:= Nil

Default cXML		:= ""
Default cAliasNS	:= "xmlns"
Default cNS			:= "http://www.portalfiscal.inf.br/nfe"

If !Empty(cXML)
	//instancia um objeto da classe TXML Manager
	oXMLAux := TXMLManager():New()

	//executa o PARSE na string XML
	lRetAux := oXMLAux:Parse( cXML )

	//registramos o NAMESPACE do arquivo XML
	If lRetAux
		lRetAux := oXMLAux:XPathRegisterNS( cAliasNS, cNS )
		If !lRetAux
			LJGrvLog(Nil, "ERRO AO REGISTRAR O NAMESPACE", oXMLAux:Error() )
		EndIf
	Else
		If !Empty( oXMLAux:Error() )
			LJGrvLog(Nil, "ERRO AO EXECUTAR O METODO PARSE: ", oXMLAux:Error() )
		ElseIf !Empty( oXMLAux:Warning() )
			LJGrvLog(Nil, "ADVERTENCIA AO EXECUTAR O METODO PARSE: ", oXMLAux:Warning() )
		EndIf
	EndIf
EndIf

Aadd( aRet, lRetAux )
Aadd( aRet, oXMLAux )

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |LjRetNfce บAutor  ณVendas Cliente      บ Data ณ  24/08/2016 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna um array com o XML das NFCe via conexao com TSS.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ ExpA1 - Array com a relacao de NFC-e				 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LjRetNFCe(dDataDe, dDataAte, cSerieDe, cSerieAte, cDocDe, cDocAte)
Local cNfeIdDe		:= ""
Local cNfeIdAte		:= ""
Local lRet 			:= .F.
Local aRet			:= {}
Local cIdEnt		:= ""		//(Tabela:SPED001 do TSS)
Local cURL			:= ""
Local cWsError 		:= ""
Local lEnvia		:= .T.
Local nTamDoc 		:= TamSx3("L1_DOC")[1]
Local nTamSerie		:= TamSx3("L1_SERIE")[1]

Default cDocDe 		:= Replicate("0",nTamDoc)
Default cDocAte		:= Replicate("9",nTamDoc)

PRIVATE	oWS		 	:= nil

cSerieDe 	:= PadR(cSerieDe , nTamSerie)
cSerieAte	:= PadR(cSerieAte, nTamSerie)
cDocDe 		:= PadR(cDocDe 	 , nTamDoc)
cDocAte		:= PadR(cDocAte	 , nTamDoc)
cNfeIdDe	:= cSerieDe+cDocDe
cNfeIdAte	:= cSerieAte+cDocAte

//Retorna a entidade correspondente a Empresa/Filial (SM0 Posicionada)
cIdEnt 		:= LjTSSIDENT("65", .F.)

cURL   		:= PadR(GetNewPar("MV_NFCEURL","http://"),250)
	
If !Empty(cIDEnt)
	oWS						:= WSNFESBRA():new()
	oWS:_URL				:= AllTrim(cURL)+"/NFESBRA.apw"
	oWS:cUSERTOKEN			:= "TOTVS"
	oWS:cID_ENT				:= cIdEnt
	oWS:cIDINICIAL			:= cNfeIdDe
	oWS:cIDFINAL			:= cNfeIdAte
	oWS:dDATADE				:= dDataDe
	oWS:dDATAATE			:= dDataAte
	oWS:nDIASPARAEXCLUSAO	:= 0
	oWS:cCNPJDESTINICIAL 	:= ""
	oWS:cCNPJDESTFINAL 		:= ""
	
	lRet := oWS:RETORNAFX() //Metodo de Retorno do XML da Nfe autorizada no SEFAZ de origem por faixa de notas.
	
	If lRet == Nil .OR. !lRet
		
		//Resgata o erro ocorrido
		cWsError := GetWscError(3)
		If Empty(cWsError)
			cWsError := GetWscError(1)
		EndIf
		
		aRet := {"ERRO", "Ocorreu erro ao tentar resgatar os Documentos no TSS: " + cWsError}
	Else
		aRet := oWS:OWSRETORNAFXRESULT:OWSNOTAS:OWSNFES3
	EndIf

Else
	//Resgata o erro ocorrido
	cWsError := GetWscError(3)
	If Empty(cWsError)
		cWsError := GetWscError(1)
	EndIf
	
	aRet := {"ERRO", "Nใo foi possํvel resgatar a entidade correspondente a Empresa: [" + SM0->M0_CODIGO + "] Filial: [" + SM0->M0_CODFIL + "]" + Chr(13) + Chr(13) + cWsError}
EndIf

Return aRet

//----------------------------------------------------------
/*/{Protheus.doc} LjBldValid
Funcao para validar informa็๕es antes da transmissใo ao SEFAZ. (Blindagem NFC-e/SAT/MF-e)
@param		 
@return 
@author  Varejo
@version P11.8
@since   24/10/2016
/*/
//----------------------------------------------------------
Function LjBldValid(nTipoNota, cTexto, cTipoNota)

Default nTipoNota := 0			//0=NFCE,1=SAT,2=MFE
Default cTexto 	  := ""			//Retorno de texto
Default cTipoNota := "NFC-e"

//Estruturas:
cTexto += LjBldVlCab(nTipoNota)						//Cabe็alho
cTexto += LjBldVlItens(nTipoNota, cTipoNota)		//Itens
cTexto += LjBldVlRodape(nTipoNota,,,, cTipoNota)	//Rodap้

If !Empty(cTexto)
	Aviso("Inconsist๊ncias " + cTipoNota, cTexto,{"OK"},3)
	LjGrvLog(cTipoNota, "Inconsist๊ncias: " + cTexto)
EndIf

Return Empty(cTexto)


//----------------------------------------------------------
/*/{Protheus.doc} LjBldVlCab
Funcao para validar informa็๕es do Cabe็alho antes da transmissใo ao SEFAZ. (Blindagem NFC-e/SAT/MF-e)
@param		nTipoNota
@return 
@author  Varejo
@version P11.8
@since   24/10/2016
/*/
//----------------------------------------------------------
Function LjBldVlCab(nTipoNota)

Local cTexto := ""			//Retorno de texto

Default nTipoNota := 0		//0=NFCE,1=SAT,2=MFE

Return cTexto


//----------------------------------------------------------
/*/{Protheus.doc} LjBldVlItens
Funcao para validar informa็๕es dos Itens antes da transmissใo ao SEFAZ. (Blindagem NFC-e/SAT/MF-e)
@param		nTipoNota		 
@param		cTipoNota
@return 
@author  Varejo
@version P11.8
@since   24/10/2016
/*/
//----------------------------------------------------------
Function LjBldVlItens(nTipoNota, cTipoNota)

Local cTexto 		:= ""						//Retorno de texto
Local aAreaSL2		:= SL2->(GetArea())		//Area SL2
Local aAreaSF4		:= SF4->(GetArea())		//Area SF4
Local cPosIpi		:= ""						//NCM do IPI, SL2 ou SB1
Local cOrigem		:= ""						//Origem do Produto
Local cSitTrib		:= ""						//Situa็ใo Tributแria
Local cCodIss		:= "" 					//Codigo do servi็o
Local cNumItem		:= ""						//N๚mero do Item
Local nTamPosIpi	:= 0						//Tamanho do NCM preenchido
Local nSitTrib		:= 0						//1=vindo da SL2;2=vindo da SF4
Local cSitTribL2	:= ""						//Retorno da Situa็ใo Tributแria
Local cAux			:= ""						//Variแvel auxiliar 1
Local cAux2			:= ""						//Variแvel auxiliar 2
Local cCodReg		:= SuperGetMv( "MV_CODREG" ,, "1" )	//C๓digo do regime tributแrio do emitente: 3=Regime Nacional; 1=Simples Nacional; 2=SN-Excesso de sub-limite de receita bruta.
Local aAreaSBx		:=	{}						//Area SBx 
Local cAlias		:= ""						//Alias SBx
Local lPOS			:= Iif(ExistFunc("STFIsPOS"), STFIsPOS(), .F.)	//Indica se eh TOTVS PDV
Local lContinua		:= .T.						//Se satisfaz as condi็๕es de ser um item FISCAL
Local cPosIpBx		:= ""						//NCM SBx
Local cDescrBx		:= ""						//Descri็ใo Produto SBx
Local nTamPosIpBx	:= 0						//Posi็ใo do tamanho NCM gravado em SBx
Local lItemGE		:= .F.						//Se o produto ้ um item de garantia estendida
Local cPrefixo		:= ""						//Prefixo SBx
Local cTipoGE		:= SuperGetMV("MV_LJTPGAR",,"GE")	//Tipo do produto Garantia Estendida
Local lRet			:= .T.						//Retorno de While 
Local lLjTESISS		:= ExistFunc("LjIsTESISS")
Local lItemISS		:= .F.						//indica se o item ้ do tipo Servico 
Local lMvNFCECNJ	:= .F.						//atribuido logo abaixo - Indica se esta apto a emitir NFC-e conjugada
Local lMvLJPRDSV	:= .F.						//atribuido logo abaixo - Indica se esta apto para emitir RPS

Default nTipoNota	:= 0						//0=NFCE,1=SAT,2=MFE
Default cTipoNota   := "NFC-e"

//verifica se possui os campos necessarios para emissao de NFC-e com RPS
lMvLJPRDSV := SuperGetMv("MV_LJPRDSV",,.F.) .AND. SL2->(ColumnPos("L2_VALISS")) > 0

//verifica se possui os campos necessarios para emissao de NFC-e com servico
lMvNFCECNJ := SuperGetMV("MV_NFCECNJ",,.F.) .AND. SL2->(ColumnPos("L2_BASEISS")) > 0 .AND. ;
SL2->(ColumnPos("L2_ALIQISS")) > 0 .AND. SL2->(ColumnPos("L2_VALISS")) > 0 .AND. SL2->(ColumnPos("L2_CODISS")) > 0

DbSelectArea("SL2")
SL2->(DbSeek(xFilial("SL2")+SL1->L1_NUM))
cL2ItemAnt := ""

If nModulo == 23 .AND. !lPos		//Front Loja
	DbSelectArea("SBI")
	aAreaSBx := SBI->( GetArea() )
	cAlias := "SBI"
	cPrefixo := "BI_"
	SBI->(DbSetOrder(2)) //BI_FILIAL + BI_TIPO + BI_COD
Else									//Venda Assistida ou Totvs PDV
	DbSelectArea("SB1")
	aAreaSBx := SB1->( GetArea() )
	cAlias := "SB1"
	cPrefixo := "B1_"
	SB1->(DbSetOrder(2)) //B1_FILIAL + B1_TIPO + B1_COD
EndIf

While SL2->( !Eof() ) .AND. ( xFilial("SL2") + SL1->L1_NUM == SL2->L2_FILIAL + SL2->L2_NUM )

	cPosIpBx 		:= ""
	cDescrBx 		:= ""
	nTamPosIpBx 	:= 0
	lRet			:= .T.
	
	(cAlias)->(DbSetOrder(2))		//Bx_FILIAL+Bx_TIPO+Bx_COD
	lItemGE 	:= &(cAlias)->( MsSeek(xFilial(cAlias) + cTipoGE + SL2->L2_PRODUTO) )
	lContinua 	:=	!lItemGE	.AND. ;		 									  	//item que nใo ้ Garantia Estendida
					((SL2->L2_ENTREGA == '1' .AND. !Empty(SL1->L1_ORCRES) ) ;	//item de or็amento filho de Retira Posterior
					.OR. SL2->L2_ENTREGA == '2' .OR. Empty(SL2->L2_ENTREGA) )	//item de or็amento Retira

	/* Tratamento para NFC-e Conjugada ou RPS*/
	If lMvLJPRDSV .OR. lMvNFCECNJ

		If lLjTESISS
			lItemISS := LjIsTESISS(SL1->L1_NUM,SL2->L2_TES)
		Else
			lItemISS := SL2->L2_VALISS > 0
		EndIf

		If lItemISS // se o item for do tipo Servico

			If lMVLJPRDSV	// Tratamento para RPS
				// No SIGAFRT, somente sera RPS se o orcamento for importado
				If NMODULO == 23
					lITemISS := !Empty(SL1->L1_NUMORIG)
				EndIf
	
				//se for item servico (RPS), ele nao ้ considerado na NFC-e
				If lItemISS
					lContinua := .F.
				EndIf
			
			Else // NFC-e Conjugada (ICMS + ISSQN)
				lItemISS := .T.
			EndIf
		EndIf

	EndIf

	If lContinua	//Eu s๓ valido se satisfazer as condi็๕es acima
	
		cNumItem := SL2->L2_ITEM

		//Pesquisa SB1/SBI:
		//NCM (NFC-e/SAT/MF-e) e Descri็ใo do Produto para valida็ใo SAT
		(cAlias)->(DbSetOrder(1))		//Bx_FILIAL+Bx_COD
		If (cAlias)->(DbSeek(xFilial(cAlias)+SL2->L2_PRODUTO))	//Preciso fazer a pesquisa tamb้m para analisar a descri็ใo do produto
			If cAlias = "SBI"
				cPosIpBx := AllTrim(SBI->BI_POSIPI)
				cDescrBx := Alltrim(SBI->BI_DESC)
			Else
				cPosIpBx := AllTrim(SB1->B1_POSIPI)
				cDescrBx := Alltrim(SB1->B1_DESC)
			EndIf
			nTamPosIpBx := Len(cPosIpi) 
		Else
			cTexto += "L2_PRODUTO, Item " + cNumItem + ": Produto " + Alltrim(SL2->L2_PRODUTO) + " nใo encontrado no cadastro de produtos.";
					+ "Favor efetuar o cadastro." + Chr(13)+Chr(10)
			lRet := .F.
		EndIf

		If lRet 	//Se encontrou o produto

			//TES: F4_CF (CFOP) -> por que o 512 ainda estแ no cadastro?
			If Len(Alltrim(SL2->L2_CF)) < 4
				cTexto += "L2_CF, Item " + cNumItem + ": CFOP " + Alltrim(SL2->L2_CF) + " precisa ter 4 dํgitos. Favor alterar no Cadastro de Tipos de Entrada/Saํda, c๓digo " + SL2->L2_TES ;
							+", aba Impostos, campo C๓d. Fiscal (L4_CF)." + Chr(13)+Chr(10)
			EndIf
			
			// Se for Servico, nao valida ORIGEM e SITUACAO TRIBUTARIA
			If !lItemISS
				If SL2->(ColumnPos("L2_CLASFIS")) > 0 .AND. !Empty(SL2->L2_CLASFIS) .And. Len(SL2->L2_CLASFIS) == 3 .And. !Empty(Substr(SL2->L2_CLASFIS,2,2))
					nSitTrib	:= 1
					cSitTribL2 := SL2->L2_CLASFIS
				Else	//para Totvspdv L2_CLASFIS Nใo ้ preenchido no totvspdv
					nSitTrib	:= 2
					//posicionamos no TES do item da venda
					If SF4->( DbSeek(xFilial("SF4") + SL2->L2_TES) )
						cSitTribL2 := SL2->L2_ORIGEM+SF4->F4_SITTRIB
					Else
						cTexto += "L2_TES, Item " + cNumItem + ": Tipo de Saํda " + Iif(Empty(SL2->L2_TES),"<em branco>",SL2->L2_TES) + " nใo encontrada no cadastro." ;
									+ Chr(13)+Chr(10)
						cSitTribL2 := SL2->L2_ORIGEM+"  "
					EndIf 
				EndIf

				cOrigem 	:= Substr(cSitTribL2,1,1)
				cSitTrib	:= Substr(cSitTribL2,2,2)

				//TES: B1_ORIGEM (Origem do produto), gravado na primeira posi็ใo de L2_CLASFIS
				If Empty(cOrigem) .OR. !(cOrigem $ "0/1/2/3/4/5/6/7/8")		//Substituํmos por valores fixos
					cTexto += cPrefixo + "ORIGEM, Item " + cNumItem + ": Origem " + Iif(Empty(cOrigem),"<em branco>",cOrigem) + " nใo encontrada no cadastro. Favor alterar no Cadastro de Produtos, c๓digo " + Alltrim(SL2->L2_PRODUTO) ;
								+ ", aba Impostos, e preencher o campo Origem (B1_ORIGEM)." + Chr(13)+Chr(10)
				EndIf

				//TES: F4_SITTRIB (Situa็ใo Tributแria)
				If !Empty(cSitTrib) .AND. !(cSitTrib $ "00/20/30/40/41/60/70/90")		//Verificar 30 e 70
					cTexto += IIf(nSitTrib=1,"L2_CLASFIS","F4_SITTRIB")+", Item " + cNumItem + ": Situa็ใo Tributแria " + Iif(Empty(cSitTrib),"<em branco>",cSitTrib) + " nใo disponํvel para " + cTipoNota + ". Favor alterar no Cadastro de Tipos de Entrada/Saํda, c๓digo " + Alltrim(SL2->L2_TES) ;
								+ ", aba Impostos, e preencher o campo Sit. Trib. ICM (F4_SITTRIB), ou verifique se ้ possํvel emitir NF-e." +Chr(13)+Chr(10)
				EndIf

			EndIf

			//C๓pia de LjNFCeDet()
			//Produto: B1_POSIPI (NCM)
			//Leio o NCM da SL2
			cPosIpi := AllTrim( SL2->L2_POSIPI )
			cCodIss	:= Alltrim(	SL2->L2_CODISS )
			nTamPosIpi := Len(cPosIpi)
			If Empty(cCodIss)
				If Empty(cPosIpi)
					//Leio o NCM da SB1/SBI
					cPosIpi := cPosIpBx
					nTamPosIpi := nTamPosIpBx
					If Empty(cPosIpi)
						cTexto += cPrefixo+STR0080/*"POSIPI, Item "*/ + cNumItem + STR0081/*": NCM "*/ + Alltrim(cPosIpi) + STR0082/*" nใo cadastrado. Favor alterar no Cadastro de Produtos, c๓digo "*/ + Alltrim(SL2->L2_PRODUTO) ;
								+STR0083/*", aba Impostos, e preencher o campo POS.IPI/NCM (B1_POSIPI)."*/ + Chr(13)+Chr(10)
					ElseIf nTamPosIpi <> 2 .AND. nTamPosIpi <> 8
						cTexto += cPrefixo+STR0080/*"POSIPI, Item "*/ + cNumItem + STR0081/*": NCM "*/ + Alltrim(cPosIpi) + STR0084/*" invแlido. O NCM deverแ ser preenchido em 2 ou 8 caracteres. Favor alterar no Cadastro de Produtos, c๓digo "*/ + Alltrim(SL2->L2_PRODUTO) ;
								+STR0083/*", aba Impostos, e preencher o campo POS.IPI/NCM (B1_POSIPI)."*/+ Chr(13)+Chr(10)
					EndIf				
				ElseIf nTamPosIpi <> 2 .AND. nTamPosIpi <> 8
					cTexto += cPrefixo + "POSIPI, Item " + cNumItem + ": NCM " + Alltrim(cPosIpi) + " deverแ ser preenchido em 2 ou 8 caracteres. Favor alterar no Cadastro de Produtos, c๓digo " + Alltrim(SL2->L2_PRODUTO) ;
							+", aba Impostos, e preencher o campo POS.IPI/NCM (B1_POSIPI)."+ Chr(13)+Chr(10)
				EndIf
			EndIf
			//Valida็๕es SAT/MFE
			If (nTipoNota == 1 .Or. nTipoNota == 2)	//SAT/MFE
	
				//B1_DESC descri็ใo do produto nใo deve conter caracteres especiais
				cAux := cDescrBx						//Descri็ใo do Produto SB1/SBI
				cAux2 := Alltrim(LjNFTrtS(cAux, .F.))	//Fun็ใo do Lojnfce.prw

				IF cAux <> cAux2
					cTexto += cPrefixo + "DESC, Item " + cNumItem + ": Descri็ใo do Produto " + Alltrim(cAux) + " estแ com caracteres especiais. Favor alterar no Cadastro de Produtos, c๓digo " + SL2->L2_PRODUTO ;
							+ Chr(13)+Chr(10)
				EndIf	
	
				//SL2 estแ ligada no SF4?
				If SF4->( DbSeek(xFilial("SF4") + SL2->L2_TES) )
		
					//F4_PISCOF (PIS/COFINS) 		//1 a 4
					cAux := SF4->F4_PISCOF
					If Empty(cAux) .OR. !(cAux $ "1/2/3/4")
						cTexto += "F4_PISCOF, Item " + cNumItem + ": PIS/COFINS " + Iif(Empty(cAux),"<em branco>",cAux) + " nใo encontrado no cadastro. Favor alterar no Cadastro de Tipos de Entrada/Saํda, c๓digo " + SL2->L2_TES ;
									+", aba Impostos, e preencher o campo PIS/COFINS (F4_PISCOF)."+ Chr(13)+Chr(10)
					EndIf
	
					//F4_PISCRED (Cred. PIS/COF)	//1 a 5
					cAux := SF4->F4_PISCRED
					If Empty(cAux) .OR. !(cAux $ "1/2/3/4/5")
						cTexto += "F4_PISCRED, Item " + cNumItem + ": Cred. PIS/COF " + Iif(Empty(cAux),"<em branco>",cAux) + " nใo encontrado no cadastro. Favor alterar no Cadastro de Tipos de Entrada/Saํda, c๓digo " + SL2->L2_TES ;
									+", aba Impostos, e preencher o campo Cred. PIS/COF (F4_PISCRED)."+ Chr(13)+Chr(10)
					EndIf
	
					If cCodReg = "3"		//Regime Nacional
						//F4_CSTPIS (Sit. Trib. PIS)	//01 a 09, e 99, desde que MV_CODREG = 3
						cAux := SF4->F4_CSTPIS
						If Empty(cAux)
							cTexto += "F4_CSTPIS, Item " + cNumItem + ": Sit. Trib. PIS " + Iif(Empty(cAux),"<em branco>",cAux) + " nใo preenchida. Favor alterar no Cadastro de Tipos de Entrada/Saํda, c๓digo " + SL2->L2_TES ;
										+", aba Outros, campo SIT.Trib.PIS, e escolher o c๓digo entre 01 e 09, e 99."+ Chr(13)+Chr(10)
						Elseif !(cAux $ "01/02/03/04/05/06/07/08/09/99")
							cTexto += "F4_CSTPIS, Item " + cNumItem + ": Sit. Trib. PIS " + Iif(Empty(cAux),"<em branco>",cAux) + " nใo disponํvel para " + cTipoNota + ". Favor alterar no Cadastro de Tipos de Entrada/Saํda, c๓digo " + SL2->L2_TES ;
										+", aba Outros, campo SIT.Trib.PIS, e escolher o c๓digo entre 01 e 09, e 99."+ Chr(13)+Chr(10)
						EndIf
	
						//F4_CSTCOF (Sit. Trib. COF)	//01 a 09, e 99, desde que MV_CODREG = 3
						cAux := SF4->F4_CSTCOF
						If Empty(cAux)
							cTexto += "F4_CSTCOF, Item " + cNumItem + ": Sit. Trib. COF " + Iif(Empty(cAux),"<em branco>",cAux) + " nใo preenchida. Favor alterar no Cadastro de Tipos de Entrada/Saํda, c๓digo " + SL2->L2_TES ;
										+", aba Outros, campo SIT.Trib.COF, e escolher o c๓digo entre 01 e 09, e 99."+ Chr(13)+Chr(10)
						Elseif !(cAux $ "01/02/03/04/05/06/07/08/09/99")
							cTexto += "F4_CSTCOF, Item " + cNumItem + ": Sit. Trib. COF " + Iif(Empty(cAux),"<em branco>",cAux) + " nใo disponํvel para " + cTipoNota + ". Favor alterar no Cadastro de Tipos de Entrada/Saํda, c๓digo " + SL2->L2_TES ;
										+", aba Outros, campo SIT.Trib.COF, e escolher o c๓digo entre 01 e 09, e 99."+ Chr(13)+Chr(10)
						EndIf
					EndIf
	
				EndIf
			Else //Validacoes NFCe
            	If SF4->(dbSeek(xFilial("SF4") + SL2->L2_TES))
            		If cCodReg $ "1|2" //Regime Simples Nacional                        
            			If SF4->F4_ICM == "S"
                        	cAux := SF4->F4_ICM 
                        	cTexto += "F4_ICM, Item " + cNumItem + ": com conte๚do " + cAux + ". Para empresas do tipo Simples Nacional essa configura็ใo nใo ้ permitida. Favor alterar no Cadastro de Tipos de Entrada/Saํda, c๓digo " + SL2->L2_TES ;
                        	+", aba Impostos, campo Calcula ICMS, e escolher a op็ใo Nao."+ Chr(13)+Chr(10)
                   		ElseIf Empty(SF4->F4_CSOSN)                            
                        	cTexto += "F4_CSOSN, Item " + cNumItem + ": com conte๚do " + "<em branco>" + ". Para empresas do tipo Simples Nacional essa configura็ใo ้ necessแria. Favor alterar no Cadastro de Tipos de Entrada/Saํda, c๓digo " + SL2->L2_TES ;
                        	+", aba Outros, campo Cod Sit SN, e inserir o c๓digo de acordo com a situa็ใo da opera็ใo do ICMS."+ Chr(13)+Chr(10)
                  		EndIf
               		EndIf                 
           		EndIf 			
			EndIf
		EndIf
	EndIf

	SL2->(DbSkip())	
EndDo

RestArea( aAreaSL2 )
RestArea( aAreaSF4 )
RestArea( aAreaSBx )

Return cTexto


//----------------------------------------------------------
/*/{Protheus.doc} LjBldVlRodape
Funcao para validar informa็๕es do Rodap้ antes da transmissใo ao SEFAZ. (Blindagem NFC-e/SAT/MF-e)
@param		 
@return 
@author  Varejo
@version P11.8
@since   24/10/2016
/*/
//----------------------------------------------------------
Function LjBldVlRodape(nTipoNota, lFrete, cCliente, cLoja, cTipoNota)

Local cTexto 		:= ""									//Retorno de texto
Local cEstSM0		:= IIf(!lEndFis, SM0->M0_ESTCOB, SM0->M0_ESTENT)
Local nPos			:= 0									//Posi็ใo do array
Local lLj950ImpCpf	:= ExistFunc("Lj950ImpCpf")				//Verifica se existe a fun็ใo que limita o valor do cliente nใo identificado
Local nMV_LJVLCID	:= SuperGetMV("MV_LJVLCID",,0)			//Conte๚do do parโmetro que limita o valor do cliente nใo identificado
Local aValLim    	:= IIf( ExistFunc("Lj950UFVal"), Lj950UFVal(), {} )	//Array de valor do limite por UF
Local aRetAux		:= {}

Default nTipoNota	:= 0									//0=NFCE,1=SAT/2=MFE
Default lFrete		:= .F.														//indica se a venda ้ Entrega a Domํcilio (com Frete informado)
Default cCliente	:= ""
Default cLoja		:= ""
Default cTipoNota   := "NFC-e"

// Valida็๕es SAT/MFE
If nTipoNota == 1 .Or. nTipoNota == 2	
	If lLj950ImpCpf .AND. Lj950ImpCpf(SL1->L1_VLRTOT)	//Se cliente padrใo e limite de cliente nใo identificado
		cTexto += "L1_VLRTOT: Foi ultrapassado o valor limite do total do " + cTipoNota + "(" + Alltrim(Transform(nMV_LJVLCID, "@E 999,999,999.99")) + ")! Favor utilizar a NF-e.";
				+ Chr(13)+Chr(10)
	EndIf

// Valida็๕es NFC-e
Else
	// procuramos o Estado em questao no array com os valores limites para cada UF  
	nPos := Ascan(aValLim,{|x| x[1] == cEstSM0})

	// se nใo for encontrado, usamos o valor limite de R$ duzentos mil, ate que os valores limites da UF sejam adicionados na funcao Lj950UFVal(LOJA950.PRW)
	If nPos < 1
		AAdd( aValLim, {"*", 200000, 0, 0} )
		nPos := Len(aValLim) 
	EndIf

	// o valor da venda ultrapassou o valor limite para emissao de NFC-e
	If SL1->L1_VLRTOT > aValLim[nPos][2] 
			cTexto += "L1_VLRTOT: Foi ultrapassado o valor total limite de (" + Alltrim(Transform(aValLim[nPos][2], "@E 999,999,999.99")) + ") estabelecido pela SEFAZ para venda com " + cTipoNota + "!";
			+ CRLF + "Favor utilizar a NF-e." + CRLF

	// o valor da venda obriga informar o endereco do destinatario OU entrega a domicilio - <enderDest> 
	ElseIf lFrete /* .OR. SL1->L1_VLRTOT > aValLim[nPos][3] */

		//verifica se algum campo necessario do SA1 nao esta preenchido
		aRetAux := LjVEndDest( cCliente, cLoja )

		If !aRetAux[1]
			cTexto := 'Identificamos que o cliente: ' + AllTrim(aRetAux[2][1]) + "-" +  AllTrim(aRetAux[2][2]) + ": " + AllTrim(aRetAux[2][3])
			cTexto += ' nใo possui essas informa็๕es em seu cadastro:' + CRLF
			cTexto += aRetAux[3]	//campos nao preenchidos
			cTexto += 'Por favor, atualize o cadastro desse cliente, pois essas informa็๕es sใo obrigat๓rias para uma venda com '
			If lFrete
				cTexto += "Entrega a Domํcilio."
			Else
				cTexto += "valor superior a R$ " + AllTrim(Transform(aValLim[nPos][2], "@E 999,999,999.99") )
			EndIf
		EndIf

	EndIf

EndIf

Return cTexto


/*/{Protheus.doc} LjAutoNFe
Faz a impressao do DANFE NF-e usando os rdmakes DANFEII e DANFEIII
@type		function
@param		cDoc, Numero do documento fiscal
@param		cSerie, Serie do documento fiscal
@param		cCliente, Codigo do Cliente
@param		cLoja, Codigo da Loja
@author  	Varejo
@version 	P12
@since   	20/11/2016
@return  	Nil
@obs		Como parametros, usamos os campos da chave unica
/*/
Function LjAutoNFe(cDoc, cSerie, cCliente, cLoja)

Local xMvLjTxNFe	:= 0	//[0]NAO transmite NF-e [1]Transmite NF-e [2]Transmite E imprime o DANFE NF-e
Local aArea			:= {}
Local aSF2Area		:= {}

Default cDoc		:= ''
Default cSerie		:= ''
Default cCliente	:= ''
Default cLoja		:= ''

/*
- Conversao do valor do parametro MV_LJTXNFE -
A principio, esse parametro foi criado com o tipo Logico,
porem foi transformado em numerico para aumentar o numero de opcoes.
*/
xMvLjTxNFe := SuperGetMV("MV_LJTXNFE",,0)
If ValType(xMvLjTxNFe) == "L"
	If xMvLjTxNFe
		xMvLjTxNFe := 1	//Somente realiza a transmissao da NF-e
	Else
		xMvLjTxNFe := 0
	EndIf
	LjGrvLog( SL1->L1_NUM, "Houve a conversao do parametro MV_LJTXNFE", xMvLjTxNFe )
EndIf

// Processo de transmissao de NF-e pelo SIGALOJA habilitado
If xMvLjTxNFe > 0
	
	If ExistFunc("U_XMLNFESEF")

		// obtem a Area do Alias corrente a da SF2
		aArea := GetArea()
		aSF2Area := SF2->( GetArea() )
		
		DbSelectArea("SF2")
		SF2->( DbSetOrder(1) )	//F2_FILIAL + F2_DOC + F2_SERIE + F2_CLIENTE + F2_LOJA
		If SF2->( DbSeek( xFilial("SF2") + cDoc + cSerie + cCliente + cLoja) )
			
			//verificamos se ้ uma NF-e NAO TRANSMITIDA	(filtro utilizado no SPEDNFE.PRX)
			If AllTrim(SF2->F2_ESPECIE) == "SPED" .AND. Empty(SF2->F2_FIMP)
		
				LjGrvLog(SL1->L1_NUM, "Iniciando processo de transmissao da NF-e", SF2->F2_DOC)
		
				//faz a transmissao da NF-e para o TSS
				LjEnviaNFe(SF2->F2_SERIE, SF2->F2_DOC, SF2->F2_CLIENTE, SF2->F2_LOJA)

				If SF2->F2_FIMP $ "T"	//[T]ransmitida com sucesso
					//verifica se a impressao do DANFE NF-e esta habilitada
					If xMvLjTxNFe = 2
						LjDANFENFe()
					EndIf
				Else
					MsgStop(STR0061 + CRLF + STR0062, "ERR_TX_NFE")
					//#"Erro ao transmitir a NF-e." #"Verifique o motivo na rotina Monitor, fa็a o ajuste e retransmita a NF-e."

					LjGrvLog(SL1->L1_NUM, "Erro ao transmitir a NF-e", SF2->F2_FIMP)
				EndIf

				LjGrvLog(SL1->L1_NUM, "Processo de transmissao da NF-e concluido", SF2->F2_DOC)
			Else
				LjGrvLog(SL1->L1_NUM, "O Documento Fiscal nao esta apto para transmissao", SF2->F2_DOC)
			EndIf
		EndIf
		
		RestArea(aSF2Area)
		RestArea(aArea)
	Else
		MsgAlert(STR0063, "ERR_NFESEFAZ")
		//"O rdmake NFESEFAZ.PRW nใo estแ presente no reposit๓rio. Portanto, a transmissใo da NF-e nใo serแ realizada."
		LjGrvLog(SL1->L1_NUM, "Transmissao da NF-e nao realizada, pois o NFESEFAZ nao esta compilado")
	EndIf

EndIf

Return Nil


/*/{Protheus.doc} LjDANFENFe
Prepara os objetos de impressao e realiza a impressao do DANFE NF-e
@type		function
@author  	Varejo
@version 	P12
@since   	20/11/2016
@return  	Nil
@obs     	Baseada na funcao SPEDDANFE() (SPEDNFE.PRX)
/*/
Static Function LjDANFENFe()

Local cFilePrint	:= ""	//nome do arquivo de impressao do DANFE
Local cChave		:= ""	//valor da chave pesquisada no Profile do usuario
Local cIDEnt		:= ""	//codigo da entidade do servidor TSS
Local cSession		:= GetPrinterSession()
Local lRetAux		:= .T.
Local oDANFE		:= Nil	//objeto da classe FwMsPrinter
Local oSetup		:= Nil	//objeto da classe FwPrintSetup
Local oProcess		:= Nil	//objeto da classe MsNewProcess

Local nFlags		:= 0	//indica quais opcoes estarao disponiveis na configuracao da impressao
Local nDestination	:= 1	//SERVER
Local nOrientation	:= 1	//PORTRAIT
Local nPrintType	:= 6	//PDF
Local aDevice		:= {}

//Entidade configurada no servidor TSS
cIDEnt := LjTSSIDEnt("55")

//Nome do arquivo que sera impresso: DANFE_ + ENTIDADE + AAAAMMSS + HHMMSS   
cFilePrint := "DANFE_" + cIDEnt + DtoS(MSDate()) + StrTran(Time(),":","")

//
// Configuracoes de Impressao baseada no Profile
//
cChave := FWGetProfString(cSession, "LOCAL", "SERVER", .T.)
If cChave <> "SERVER"
	nDestination := 2	//CLIENT
EndIf

cChave := FWGetProfString(cSession, "ORIENTATION", "PORTRAIT", .T.)
If cChave <> "PORTRAIT"
	nOrientation := 2	//LANDSCAPE
EndIf

aDevice := {"DISCO","SPOOL","EMAIL","EXCEL","HTML","PDF"}
cChave := FWGetProfString(cSession, "PRINTTYPE", "SPOOL", .T.)
If Empty(cChave)
	cChave := "PDF"
EndIf
nPrintType := aScan( aDevice, {|x| x == cChave} )

//
// FWPrintSetup
//
nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN // indica quais opcoes estarao disponiveis
oSetup := FWPrintSetup():New(nFlags, "DANFE")

oSetup:SetPropert(PD_PRINTTYPE   , nPrintType)
oSetup:SetPropert(PD_ORIENTATION , nOrientation)
oSetup:SetPropert(PD_DESTINATION , nDestination)
oSetup:SetPropert(PD_MARGIN      , {60,60,60,60})
oSetup:SetPropert(PD_PAPERSIZE   , 2)
oSetup:CQTDCOPIA := "01"

//
// FWMsPrinter
//
oDANFE := FWMSPrinter():New(cFilePrint, IMP_PDF, .F. /*lAdjustToLegacy*/, /*cPathInServer*/, .T.)

oDANFE:SetCopies( Val(oSetup:CQTDCOPIA) )

//
// Ponto de Entrada para customizar os objetos de impressao
//
If ExistBlock( "SPNFESETUP" )
	Execblock( "SPNFESETUP" , .F. , .F. , {oDANFE, oSetup} )
Else		
	// Interface para o usuario configurar os parametros de impressao
	lRetAux := oSetup:Activate() == PD_OK
EndIf

If lRetAux

	//
	// Atualiza os parametros no Profile
	//
	FwWriteProfString( cSession, "LOCAL"      , If(oSetup:GetProperty(PD_DESTINATION)==1 ,"SERVER"    ,"CLIENT"    ), .T. )
	FwWriteProfString( cSession, "PRINTTYPE"  , If(oSetup:GetProperty(PD_PRINTTYPE)==2   ,"SPOOL"     ,"PDF"       ), .T. )
	FwWriteProfString( cSession, "ORIENTATION", If(oSetup:GetProperty(PD_ORIENTATION)==1 ,"PORTRAIT"  ,"LANDSCAPE" ), .T. )

	// Realiza a impressao do DANFE NF-e e tambem controla as duas barras de progresso
	oProcess := MsNewProcess():New( { || LjProcDNFe(oProcess, cIDEnt, oDANFE, oSetup, cFilePrint) } , STR0075 , STR0041+"..." , .T. ) //#"Imprimindo DANFE NF-e" #"Aguarde"		
	oProcess:Activate()
EndIf

Return Nil


/*/{Protheus.doc} LjProcDNFe
Faz a impressao do DANFE NF-e usando os rdmakes DANFEII e DANFEIII
@type		function
@param		oProcess, objeto que controla a barra de progresso
@param		cIDEnt, entidade do servidor TSS
@param		oDANFE, objeto da classe FWMSPrinter
@param		oSetup, objeto da classe FWPrintSetup
@param		cFilePrint, nome do arquivo que sera impresso
@author  	Varejo
@version 	P12
@since   	20/11/2016
@return  	Nil
/*/
Static Function LjProcDNFe( oProcess, cIDEnt, oDANFE, oSetup, cFilePrint )

Local nI 			:= 0
Local nX			:= 0
Local nTentativa	:= 5
Local nIntervalo	:= 5	//em segundos
Local nVerDANFE		:= 0	//versao do rdmake DANFEII ou DANFEIII
Local lLoja			:= .T.	//indica que ้ SIGALOJA (usado no DANFEII e DANFEIII)
Local lExistNFe		:= .F.	//indica se o DANFE NF-e foi impresso
Local cMvLjTNInt	:= SuperGetMV("MV_LJTNINT",,"5;5")
Local aMvLjTNInt	:= {}	//[1] Numero de Tentativas [2]Intervalo em segundos entre eals
Local cRdMake		:= "" //Verifica qual RdMake a ser impresso

Default oProcess	:= Nil
Default oDANFE		:= Nil
Default oSetup		:= Nil
Default cFilePrint	:= ""

/*
MV_LJTNINT
Indica o numero de tentativas e o intervalo em segundos entre elas. Devem ser separadas por ;
*/
aMvLjTNInt := StrTokArr( AllTrim(cMvLjTNInt), ";" )
If Len(aMvLjTNInt) >= 2
	//configura Numero de Tentativas e Intervalo entre cada uma
	nTentativa := Val(aMvLjTNInt[1])
	nIntervalo := Val(aMvLjTNInt[2])
ElseIf Len(aMvLjTNInt) = 1
	//configura somente o Numero de Tentativas
	nTentativa := Val(aMvLjTNInt[1])
	nIntervalo := 5	// valor padrao
EndIf

//indica a versao do rdmake utilizada
If ExistFunc("U_DANFE_V")
	nVerDANFE := U_DANFE_V()
ElseIf ExistFunc("U_DANFE_VI")
	nVerDANFE := U_DANFE_VI()
EndIf

//DANFE modo Retrato - DANFEII.PRW
cRdMake := "U_PRTNFESEF"

If nVerDANFE >= 20100824 .AND. oSetup:GetProperty(PD_ORIENTATION) <> 1
		//DANFE modo Paisagem - DANFEIII.PRW			
	cRdMake := "U_DANFE_P1"
EndIf

If ExistFunc(cRdMake)


	//atribui o valor maximo da primeira barra de progresso
	oProcess:SetRegua1( nTentativa )
	
	For nI := 1 to nTentativa
		//incrementa a primeira barra de progresso
		oProcess:IncRegua1(STR0064 + cValToChar(nI) + " / " + cValToChar(nTentativa))	//"Tentativa "
		
		 //atribui o valor maximo da segunda barra de progresso
		oProcess:SetRegua2( nIntervalo )
	
	    If oProcess:lEnd
	    	MsgInfo(STR0066, "DANFE_CANCEL")	//"Impressใo do DANFE cancelada pelo usuแrio"
	    	Exit
		EndIf

	//
	// Bloco de Impressao
	//
		If cRdMake == "U_PRTNFESEF" .AND. nVerDANFE >= 20100824 
			lExistNFe := U_PrtNFeSEF(cIDEnt, Nil, Nil, oDANFE, oSetup, cFilePrint, lLoja)
			
		ElseIf cRdMake == "U_DANFE_P1"
			lExistNFe := U_DANFE_P1(cIDEnt, Nil, Nil, oDANFE, oSetup, lLoja)
		Else
			lExistNFe := U_PrtNFeSEF(cIDEnt, lLoja)
		EndIf
	
		// se o DANFE foi impresso ou o status da nota nao eh mais (T)ransmitida
		If lExistNFe .OR. SF2->F2_FIMP <> "T"
			Exit
		ElseIf nI = nTentativa
			MsgAlert(STR0067, "RET_SEFAZ") //"A impressใo do DANFE nใo foi realizada, pois ainda nao houve retorno da SEFAZ."				 
			Exit //se a NF-e nao foi autorizada, abortamos o processo
		EndIf
	
	    For nX := nIntervalo to 1 Step -1
			oProcess:IncRegua2( STR0065 + cValtoChar(nX) + "s" ) //"Tentando novamente em "			
			Sleep(1000)
		Next	
	Next
Else
	MsgAlert(STR0104 + IIF(cRdMake == "U_PRTNFESEF", "DANFEII.PRW", "DANFEIII.PRW")+ STR0105, "ERR_DANFE") 
	//"O rdmake " ##" nใo estแ presente no reposit๓rio. Portanto, a impressใo da DANFE nใo serแ realizada."
EndIf


Return Nil


/*/{Protheus.doc} LjTpFrete
Retorna o tipo do Frete (CIF ou FOB)
@type		function
@param		cTpFrete Tipo do Frete
@author  	michael.gabriel
@version 	P11.80
@since   	30/05/2017
@return  	cTipoFrete
/*/
Static Function LjTpFrete( cTpFret )

Local cTipoFrete	:= ""
Local nPosHeader	:= 0	// posicao do campo L2_VALFRE no "aHeader" presente no aItensNFCe
Local nPosCols		:= 0	// posicao do item o qual contem um valor de frete (L2_VALFRETE)

Default cTpFret		:= ""

// verifica se os itens ja estao carregados
If Len(aItensNFCe) > 1

	//procura a posicao do campo L2_VALFRE no "aHeader"	
	nPosHeader := aScan( aItensNFCe[1], {|x| x == "L2_VALFRE"} )
	//verifica se algum item possui valor de frete
	If nPosHeader > 0	
		nPosCols := aScan( aItensNFCe, {|x| x[nPosHeader] > 0}, 2 )
	EndIf

EndIf

// se houver algum item com frete
If nPosCols > 0
	If cTpFret $ "S|0"
		cTipoFrete := "S"	//Sem Frete
	ElseIf cTpFret $ "C|1"
		cTipoFrete := "C"	//CIF
	ElseIf cTpFret $ "F|2"
		cTipoFrete := "F"	//FOB
	EndIf
Else
	cTipoFrete := "S" 
EndIf

Return cTipoFrete


/*/{Protheus.doc} LjVEndDest
Valida se os dados do cadastro do cliente esta apto para gerar a tag <enderDest>
@type		function
@param		lFrete Indica se Entrega a Domicilio
@param		cCliente Codigo do Cliente a ser validado
@param		cLoja Codigo da Loja a ser validado
@author  	michael.gabriel
@version 	P11.80
@since   	31/05/2017
@return  	cTexto
/*/
Static Function LjVEndDest( cCliente, cLoja )

Local cX3Titulo		:= ""	//titulo do campo no SX3
Local cCamposErr	:= ""	//campos que nao estao preenchidos
Local nI			:= 0
Local aSA1			:= {}
Local aAreaSA1		:= SA1->( GetArea() )
Local aRet			:= {.T., {}, ""}	//[1](L):Informacao Validada [2](A):Codigo e Loja [3](C):campos nao preenchidos

Default cCliente	:= ""
Default cLoja		:= ""

If SA1->( DbSeek(xFilial("SA1") + cCliente + cLoja) )

	Aadd( aSA1, {SA1->A1_END		, "A1_END"		} )
	Aadd( aSA1, {SA1->A1_BAIRRO		, "A1_BAIRRO"	} )
	Aadd( aSA1, {SA1->A1_EST		, "A1_EST"		} )
	Aadd( aSA1, {SA1->A1_COD_MUN	, "A1_COD_MUN"	} )

	//verificamos se todos os campos necessarios para a tag <enderDest> estใo preenchidos
	For nI := 1 to Len(aSA1)
		If Empty( aSA1[nI][1] )
			cX3Titulo := AllTrim( GetSX3Cache(aSA1[nI][2], "X3_TITULO") )
			cCamposErr += "* " + cX3Titulo + " (" + aSA1[nI][2] + ")" + CRLF
		EndIf
	Next
EndIf

//verifica se algum campo necessario do SA1 nao esta preenchido
If !Empty(cCamposErr)
	aRet[1] := .F.	
	aRet[2] := {SA1->A1_COD, SA1->A1_LOJA, SA1->A1_NOME}
	aRet[3] := cCamposErr 
EndIf

RestArea(aAreaSA1)
aSize(aSA1, 0)

Return aRet

/*/{Protheus.doc} LjColsItem
Carrega o array estatico aItensNFCe com os itens que estarao presentes no arquivo eletronico
@param   cL1Filial Filial do Orcamento
@param   cL1Num	Numero do Orcamento
@type		function
@author  	michael.gabriel
@version 	P11.80
@since   	05/06/2017
/*/
Static Function LjColsItem( cL1Filial, cL1Num )

Local cTipoItem		:= "_ICMS"							// tipo do item (ICMS ou ISSQN)
Local cAliasSBx		:= ""
Local cUltItem		:= "" 								// ultimo item processado
Local lSIGALOJA		:= NMODULO == 12					// verifica se o m๓dulo ้ SIGALOJA, pois no SIGAFRT nใo ้ necessแrio proporcionalizar as formas de pagamento
Local lPOS			:= Iif(ExistFunc("STFIsPOS"), STFIsPOS(), .F.)
Local lItemGE		:= .F.								// indica se o item ้ do tipo Garantia Estendida
Local lItemSF		:= .F.								// indica se o item ้ do tipo Servi็o Financeiro
Local aAreaSBx		:= {}								// armazena a area do cadastro de produto (SB1 ou SBI)
Local aAreaSL2		:= SL2->(GetArea())					// armazena a area do SL2
// variaveis relacionadas a Dicionario de Dados
Local cMvLjTpGar	:= SuperGetMV("MV_LJTPGAR",,"GE")	//Tipo do produto Garantia Estendida
Local cMvLjTpSF		:= SuperGetMV("MV_LJTPSF",,"SF")			//Tipo do produto Servi็o financeiro
Local nTmB1Tipo		:= 0
Local lMvLjPrdSv	:= SuperGetMv("MV_LJPRDSV",,.F.)	// verifica se esta ativa a implementacao de venda com itens de "produto" e itens de "servico" em Notas Separadas
Local lMvNFCeCnj	:= SuperGetMV("MV_NFCECNJ",,.F.)	// indica se usa NFC-e conjugada
Local lCamposISS	:= .F.								// veririca se existe os campos para trabalhar com ISS

Default cL1Filial	:= ""
Default cL1Num		:= ""

If NMODULO == 23 .AND. !lPos
	aAreaSBx := SBI->( GetArea() )
	cAliasSBx := "SBI"
	SBI->( DbSetOrder(2) ) //BI_FILIAL + BI_TIPO + BI_COD
Else
	aAreaSBx := SB1->( GetArea() )
	cAliasSBx := "SB1"
	SB1->( DbSetOrder(2) ) //B1_FILIAL + B1_TIPO + B1_COD
EndIf

//verifica se existe os campos para trabalhar com ISS
lCamposISS := SL2->(ColumnPos("L2_BASEISS")) > 0 .AND. SL2->(ColumnPos("L2_ALIQISS")) > 0 .AND. ;
SL2->(ColumnPos("L2_VALISS")) > 0 .AND. SL2->(ColumnPos("L2_CODISS")) > 0

LjGrvLog( cL1Num, "MV_LJPRDSV - RPS: ", lMvLJPRDSV )
LjGrvLog( cL1Num, "MV_NFCECNJ - NFC-e Conjugada: ", lMvNFCeCnj )
LjGrvLog( cL1Num, "SL2 possui os campos ALIQISS/BASEISS/VALISS/CODISS", lCamposISS )

//Tratamento para o campo B1_TIPO
nTmB1Tipo := GetSx3Cache("B1_TIPO","X3_TAMANHO")
cMvLjTpGar := PadR(cMvLjTpGar, nTmB1Tipo)
cMvLjTpSF := PadR(cMvLjTpSF, nTmB1Tipo)

SL2->( DbSetOrder(1) )	//L2_FILIAL + L2_NUM
If SL2->( DbSeek(cL1Filial + cL1Num) )

	While SL2->(!EoF()) .AND. SL2->L2_FILIAL + SL2->L2_NUM == cL1Filial + cL1Num		

		If SL2->L2_SITUA == "05"
			LjGrvLog( SL1->L1_NUM, "Item: |" + SL2->L2_ITEM + "| Produto |" + SL2->L2_PRODUTO + "| IT IGNORADO: EXCLUIDO" )
			SL2->( DbSkip() )
			Loop
		ElseIf Rtrim(cUltItem) == RTrim(SL2->L2_ITEM)			
			LjGrvLog( SL1->L1_NUM, "Item: |" + SL2->L2_ITEM + "| Produto |" + SL2->L2_PRODUTO + "| IT IGNORADO: JA PROCESSADO" )
			SL2->( DbSkip() )
			Loop
		EndIf

		//Verifica se o item ้ do tipo Servico
		If lCamposISS .AND. (lMvLjPrdSv .OR. lMvNFCeCnj)
			cTipoItem := LJTipoItem()		
		EndIf
		
		If cTipoItem == "_RPS"
			LJTotNaoFi(Nil, Nil, .T.)
			SL2->( DbSkip() )
			Loop
		EndIf

		lItemGE := &(cAliasSBx)->( MsSeek(xFilial(cAliasSBx) + cMvLjTpGar + SL2->L2_PRODUTO) )

		If !lItemGE
			lItemSF := &(cAliasSBx)->( MsSeek(xFilial(cAliasSBx) + cMvLjTpSF + SL2->L2_PRODUTO) )
		EndIf

		If !lItemGE .AND. ;									  		//item que nใo ้ Garantia Estendida
		!lItemSF .AND. ; 									  		//item que nใo ้ Servi็o Financeiro
		( (SL2->L2_ENTREGA == '1' .AND. !Empty(SL1->L1_ORCRES) ) ;	//item de or็amento filho de Retira Posterior
		.OR. SL2->L2_ENTREGA == '2' .OR. Empty(SL2->L2_ENTREGA) )	//item de or็amento Retira

			Aadd( aItensNFCe, { cTipoItem		,;	//tipo do item (ICMS ou ISSQN)
							 	SL2->L2_FILIAL	,;
							 	SL2->L2_NUM		,;
							 	SL2->L2_ITEM	,;
							 	SL2->L2_PRODUTO	,;
							 	SL2->L2_VALFRE	,;
							 	SL2->( Recno() )})

			If lPos .OR. ( lSIGALOJA .AND. !Empty(SL2->L2_GARANT) )
				LjTotNaoFi(Nil, lItemGE)
			EndIf

			// ultimo item processado
			cUltItem := SL2->L2_ITEM
		Else
			LjTotNaoFi(Nil, lItemGE)
		EndIf

		SL2->( DbSkip() )
	End
EndIf

RestArea(aAreaSBx)
RestArea(aAreaSL2)

Return Nil


/*/{Protheus.doc} LjTipoItem
Identifica o tipo do item (ICMS, ISSQN ou RPS)
@type		function
@author  	michael.gabriel
@version 	P11.80
@since   	05/06/2017
@return  	cRet Retorna o tipo do item
/*/
Static Function LjTipoItem()

Local cRet			:= "_ICMS"
Local lMvLjPrdSv	:= SuperGetMv("MV_LJPRDSV",,.F.)	// verifica se esta ativa a implementacao de venda com itens de "produto" e itens de "servico" em Notas Separadas
Local lMvNFCeCnj	:= SuperGetMV("MV_NFCECNJ",,.F.)	// indica se usa NFC-e conjugada
Local lItemISS		:= .F.

/*
	Tratamento para RPS ou NFC-e Conjugada
*/
If lMvLjPrdSv .OR. lMvNFCeCnj

	lItemISS := LjIsTESISS(SL1->L1_NUM, SL2->L2_TES)

	If lItemISS
		// tratamento para RPS
		If lMVLJPRDSV

			// no SIGAFRT, somente ้ possํvel vender servico (RPS) com orcamentos importados
			If NMODULO == 23
				lITemISS := !Empty(SL1->L1_NUMORIG)
			EndIf

			// se for Item com RPS, ele nao ้ considerado na NFC-e
			If lItemISS
				cRet := "_RPS"
			Else
				LjGrvLog( SL1->L1_NUM, "Item: |" + SL2->L2_ITEM + "| Produto |" + SL2->L2_PRODUTO + "| ERRO: RPS COM ORCAMENTO NAO IMPORTADO")
			EndIf

		// tratamento para NFC-e conjugada (ICMS + ISSQN)
		ElseIf lMvNFCeCnj
			lItemISS := .T.			
			cRet := "_ISSQN"

		// considera item de ICMS
		Else
			LjGrvLog( SL1->L1_NUM, "Item: |" + SL2->L2_ITEM + "| Produto |" + SL2->L2_PRODUTO + "| ERRO: SERVICO SEM RPS OU NFC-E CONJUGADA")
		EndIf
	EndIf

EndIf

LjGrvLog( SL1->L1_NUM, "Item: |" + SL2->L2_ITEM + "| Produto |" + SL2->L2_PRODUTO + "| _status: " + cRet)

Return cRet


/*/{Protheus.doc} LjHeaderIt
Carrega os campos que farao parte do array estatico aItensNFCe
@type		function
@author  	michael.gabriel
@version 	P11.80
@since   	05/06/2017
@return  	aItensNFCe
@obs		Ao alterar os campos dessa funcao, deve se alterar a funcao LjColsItem
/*/
Static Function LjHeaderIt()

Local aAux := {} 

aAux := {{"_TIPO"	,;	//usado somente para identificacao do tipo do produto
		"L2_FILIAL"	,;
		"L2_NUM"	,;
		"L2_ITEM"	,;
		"L2_PRODUTO",;
		"L2_VALFRE"	,;
		"R_E_C_N_O_"}}

// alimentamos o array estatico aItensNFCe
aItensNFCe := aClone(aAux)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} LjObgCpVen
Valida a obrigatoriedade da impressใo do comprovante de venda NFC-e.
@author  eduardo.sales
@since   27/12/2017
@version P12
/*/
//-------------------------------------------------------------------
Function LjObgCpVen(aMensagem)

Local lRet			:= .F.
Local cMVNFCEIMP	:= SuperGetMV("MV_NFCEIMP",,1)

Default aMensagem	:= {}

If cMVNFCEIMP == 2
	aMensagem := Array(3)
	aMensagem[1] := STR0101	// "Finaliza็ใo de Venda nใo realizada."
	aMensagem[2] := STR0102 + Chr(10) + STR0103	// "Verifique se a impressora estแ ligada e conectada." + "O parโmetro MV_NFCEIMP estแ configurado com 2, o que obriga a impressใo da NFC-e."
	aMensagem[3] := STR0009 // "OK"

	lRet := .T.
EndIf

Return lRet

/*/
{Protheus.doc} LjNFCeWTot
Alimenta o array estatico aNFCeW02 basaeado no leiaute da NT
@type		function
@param   	cGrupoTot  - Grupo Totalizador
@author  	michael.gabriel
@version 	P11.80
@since   	23/06/2017
/*/
Static Function LjNFCeWTot(cGrupoTot)

Local aGrupoTot := {}

Default cGrupoTot := "ICMSTOT"

If cGrupoTot == "ICMSTOT"
	//ICMSTot
	aGrupoTot := Array(14)

	aGrupoTot[01] := 0			//vBC - W03
	aGrupoTot[02] := Array(6)
	aGrupoTot[02][1] := 0		//vICMS - W04
	aGrupoTot[02][2] := 0		//vICMSDeson - W04a
	aGrupoTot[02][3] := 0		//vFCP- W04b
	aGrupoTot[02][4] := 0		//vFCPUFDest - W04c
	aGrupoTot[02][5] := 0		//vICMSUFDest - W04e
	aGrupoTot[02][6] := 0		//vICMSUFRemet - W04g
	aGrupoTot[03] := 0			//vBCST - W05
	aGrupoTot[04] := Array(3)	
	aGrupoTot[04][1] := 0		//vST - W06
	aGrupoTot[04][2] := 0		//vFCPST - W06a
	aGrupoTot[04][3] := 0		//vFCPSTRet - W06b
	aGrupoTot[05] := 0			//vProd - W07
	aGrupoTot[06] := 0			//vFrete - W08
	aGrupoTot[07] := 0			//vSeg - W09
	aGrupoTot[08] := Array(2)
	aGrupoTot[08][1] := 0		//vDesc item - W10	
	aGrupoTot[08][2] := 0		//vDesc proporcional - W10
	aGrupoTot[09] := 0			//vII -W11
	aGrupoTot[10] := Array(2)
	aGrupoTot[10][1] := 0		//vIPI - W12
	aGrupoTot[10][2] := 0		//vIPIDevol - W12a
	aGrupoTot[11] := 0			//vPIS -W13
	aGrupoTot[12] := 0			//vCOFINS - W14
	aGrupoTot[13] := 0			//vOutro - W15
	aGrupoTot[14] := Array(2)
	aGrupoTot[14][1] := 0		//vNF - W16
	aGrupoTot[14][2] := Array(4)	
	aGrupoTot[14][2][1]	:= 0 	//vTotTrib - W16a
	aGrupoTot[14][2][2]	:= 0
	aGrupoTot[14][2][3]	:= 0
	aGrupoTot[14][2][4]	:= 0
Else
	//ISSQNTot
	aGrupoTot := Array(5)

	aGrupoTot[01] := 0		//vServ - W18	
	aGrupoTot[02] := 0		//vBC - W19
	aGrupoTot[03] := 0		//vISS - W20
	aGrupoTot[04] := 0		//vPIS - W21
	aGrupoTot[05] := Array(8)
	aGrupoTot[05][1] := 0	//vCOFINS - W22
	aGrupoTot[05][2] := 0	//dCompet - W22a
	aGrupoTot[05][3] := 0	//vDeducao - W22b
	aGrupoTot[05][4] := 0	//vOutro - W22c
	aGrupoTot[05][5] := 0	//vDescIncond - W22d
	aGrupoTot[05][6] := 0	//vDescCond - W22e
	aGrupoTot[05][7] := 0	//vISSRet - W22f
	aGrupoTot[05][8] := 0	//cRegTrib - W22g
EndIf

Return aGrupoTot


/*/
{Protheus.doc} NT2016002
Valida a versao da NFC-e retornada do TSS
@type		function
@author  	michael.gabriel
@version 	P11.80
@since   	22/06/2017
@return  	lRet
/*/
Static Function NT2016002()

Local cMensagem		:= ""
Local cMvAmbNFCe	:= ""
Local cMvVerNFCe	:= ""
Local lRet			:= .F.
Local aGetMvTSS		:= {}

//Obtemos a VERSAO da NFC-e do TSS
aGetMvTSS := LjGetMVTSS("MV_VERNFCE")
If aGetMvTSS[1]
	cMvVerNFCe := AllTrim(aGetMvTSS[2])
EndIf
	
//Obtemos o AMBIENTE da NFC-e do TSS
aGetMvTSS := LjGetMVTSS("MV_AMBNFCE","1")
If aGetMvTSS[1]
	cMvAmbNFCe := SubStr(aGetMvTSS[2], 1, 1)
EndIf

If Empty(cMvVerNFCe)
	cMensagem := "Versใo da NFC-e nใo configurada."
	cMensagem += (CRLF + "Por favor, altere a Versใo da NFC-e no servidor TSS:")
	cMensagem += (CRLF + "Venda Assistida (LOJA701) > A็๕es Relacionadas > NFC-e > Parโmetros > Versใo NFC-e")

ElseIf cMvVerNFCe >= "4.00"
	// PRODUCAO
	If cMvAmbNFCe == "1"
		If DDATABASE >= CtoD('04/12/17')	// versao 1.20
			lRet := .T.
		Else
			cMensagem := "Para a versใo 4.00, o ambiente de PRODUวรO serแ liberado ap๓s 04/12/2017"
		EndIf	
	// HOMOLOGACAO
	ElseIf cMvAmbNFCe == "2"
		If DDATABASE >= CtoD('20/11/17')	// versao 1.20
			lRet := .T.
		Else
			cMensagem := "Para a versใo 4.00, o ambiente de HOMOLOGAวรO serแ liberado ap๓s 20/11/2017"
		EndIf
	EndIf

ElseIf cMvVerNFCe == "3.10"
	If DDATABASE >= CtoD('02/07/18')
		cMensagem := "A partir do dia 02/07/2018, nใo serแ permitido utilizar a versใo 3.10"
		cMensagem += (CRLF + "Por favor, altere a Versใo da NFC-e no servidor TSS:")
		cMensagem += (CRLF + "Venda Assistida (LOJA701) > A็๕es Relacionadas > NFC-e > Parโmetros > Versใo NFC-e")
	Else
		lRet := .T.
	EndIf
Else
	cMensagem := "Versใo de NFC-e invแlida."
	cMensagem += (CRLF + "Por favor, altere a versใo da NFC-e no servidor TSS:")
	cMensagem += (CRLF + "Venda Assistida (LOJA701) > A็๕es Relacionadas > NFC-e > Parโmetros > Versใo NFC-e")
EndIf

If !lRet .AND. !isBlind()
	Aviso( "NT 2016.002", cMensagem, {"Ok, Entendi"}, 2 )
EndIf

Return lRet


/*/
{Protheus.doc} LjNFCeMod9
Verifica se a UF permite emissao de NFC-e em Contingencia
@type		function
@author  	michael.gabriel
@version 	P11.80
@since   	22/06/2017
@return  	lRet
/*/
Static Function LjNFCeMod9()

Local cMvModNFCe:= ""	//Modalidade de Operacao do NFC-e
Local cMsgErro	:= ""
Local lRet		:= .T.
Local aAnaliLeg := {}
Local aGetMvTSS	:= {}
			
//Verifica se a UF permite emissao de NFC-e na modalidade 9-Conting๊cia Offline
aAnaliLeg := LjAnalisaLeg(76)

If aAnaliLeg[1]

	aGetMvTSS := LjGetMVTSS("MV_MODNFCE")
	If aGetMvTSS[1]
		cMvModNFCe := SubStr( aGetMvTSS[2], 1, 1 )
		If cMvModNFCe == "2"
			cMvModNFCe := "9"
		EndIf

		If cMvModNFCe == "9"
			lRet := .F.

			cMsgErro := "A VENDA NAO SERม CONCLUอDA. Sem conexใo para emissใo de Nota Fiscal(NFC-e)." + Replicate(CRLF,2)
			cMsgErro += "Solu็ใo: " + aAnaliLeg[5] + Replicate(CRLF,2)
			cMsgErro += "Entre em contato com o Administrador do Sistema"

			Aviso("", cMsgErro, {"Ok, Entendi"}, 3)
			LjGrvLog("", "Mensagem de Erro:", cMsgErro)
		EndIf
	Else
		lRet := .F.
	EndIf
EndIf			

Return lRet


/*/
{Protheus.doc} LjNFCeClr
Reseta as variaveis estaticas usadas na montagem do XML e na transmissao
@type		function
@author  	michael.gabriel
@version 	P11.80
@since   	23/06/2017
/*/
Function LjNFCeClr( nOpcao )

Default nOpcao := 1

//variaveis usadas at้ o fim da transmissao
If nOpcao == 1

	//resetamos a variavel com as Entidades carregadas
	If ValType( aIDEnt ) == "A"
		aSize( aIDEnt, 0 )
	EndIf

	//destruimos a variavel estatica com os valores do parametros do TSS
	If ValType( aMvTSS ) == "A"
		aSize( aMvTSS, 0 )
		aMvTSS := Nil
	EndIf

	//resetamos as variaveis estaticas do fonte LOJXFUNG.PRW
	LjxSetRGer()
	LjxSetRGar()

//variaveis usadas at้ a montagem do XML
ElseIf nOpcao == 2

	If ValType( aNFCeW02 ) == "A"
		aSize( aNFCeW02, 0 )
	EndIf

	If ValType( aNFCeW17 ) == "A"
		aSize( aNFCeW17, 0 )
	EndIf

	If ValType( aICMSST ) == "A"
		aSize( aICMSST, 0 )
	EndIf

	If ValType( aItensNFCe ) == "A"
		aSize( aItensNFCe, 0 )
		aItensNFCe := Nil
	EndIf

	//resetamos o vetor de totalizador nใo fiscal
	aTotNaoFis := {0,0,0}
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} LjAbrImp
Valida a conexใo com a impressora 
@author  eduardo.sales
@since   12/04/2018
@version P12
/*/
//-------------------------------------------------------------------
Function LjAbrImp()

Local cEstacao		:= LjGetStation("CODIGO")
Local cImpressora	:= LjGetStation("IMPFISC") 
Local cPorta		:= LjGetStation("PORTIF")
Local cPdv			:= LjGetStation("PDV")
Local nHandle		:= 0
Local lRet			:= .F.
Local cCrLf			:= Chr(10)
Local cMensagem		:= ""

nHandle := INFAbrir(cImpressora, cPorta)

If nHandle == 0
	lRet := .T.
Else
	cMensagem := "Nใo foi possํvel conectar com a Impressora Nใo-Fiscal:"
	cMensagem += cCrLf + "- Modelo: " + cImpressora
	cMensagem += cCrLf + "- PDV: " + cPdv
	cMensagem += cCrLf + "- Esta็ใo: " + cEstacao
	cMensagem += cCrLf + cCrLf + "Verifique se a impressora estแ conectada ou se o atalho do SmartClient estแ devidamente configurado com o n๚mero de esta็ใo correta."
	
	MsgAlert(cMensagem, STR0003)
EndIf

Return lRet



//----------------------------------------------------------------------
/*/{Protheus.doc} LjNfceMsPr - Mensagem de Procedimentos ao Usuแrio
Orienta o usuแrio como proceder antes de ligar para o suporte: BLINDAGEM
@author  marisa.cruz
@since   03/05/2018
@version P12
/*/
//----------------------------------------------------------------------
Static Function LjNfceMsPr(cCodErro)

Local cMsg 		:= ""
Local cCrLf		:= Chr(10)

Default cCodErro := ""	//C๓digo do Erro da Rejei็ใo TSS

Do Case
Case cCodErro = "703"	;//"Rejeicao: Data-Hora de Emissao posterior ao horario de recebimento"
	.OR. ;
	cCodErro = "704"	//"Rejeicao: NFC-e com Data-Hora de emissao atrasada"

	cMsg := STR0108 + cCrLf + cCrLf		//"P R O C E D I M E N T O S"
	
	cMsg += STR0109 + cCrLf +;	//"- Verifique o parโmetro MV_NFCEUTC: O fuso horแrio estแ correspondente ao local fํsico, onde se encontra o Servidor TSS?" 
		 STR0110 + cCrLf +;		//"- Verifique se a data e hora desta esta็ใo (PDV) estใo corretos."
		  cCrLf +;
		 STR0111	//"Link do TDN - Desvendando o NFC-e: http://tdn.totvs.com/pages/releaseview.action?pageId=210055818"

EndCase

//Se houver mensagem, deixar dois espa็os em branco antes dos procedimentos para a exibi็ใo da mensagem
If !Empty(cMsg)
	cMsg := cCrLf + cCrLf + cMsg
EndIf

Return cMsg	