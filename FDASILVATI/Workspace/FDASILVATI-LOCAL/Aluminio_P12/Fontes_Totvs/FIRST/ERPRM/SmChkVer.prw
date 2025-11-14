#INCLUDE "smchkver.ch"
#Include "Protheus.ch"
#Include "SDIC.ch"
#include "sm_relat.ch"   //nao retirar

Static __lError := .F.
Static __cTrace := ""
Static __lInX31 := .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SMChkVer ³ Autor ³ Edson Maricate        ³ Data ³ 30.07.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de verificacao do dicionario de dados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function SMChkVer()

Local aPerg := {}
Local cVersaoDic := SubStr( BraGetDicVer(), 3, 8 )  // Obtem apenas o codigo referente a data
Local lIsRm := (FindFunction("FWGetProduct") .And. FWGetProduct() == "RM")
Private cArray := {}

// Metodo antigo de verificacao

/* atualizando todas as tabelas do sistema - incluindo o campo FILIAL */	
If cVersaoDic >= "20080213"
	If !SmExistVer( "20080213" )
 		Processa({|| SmAuxChkVer({"SA1","SA6","SED","SA2","SE1","SE2","SE3","SEP","SM2","SE5","SE9","SA7","SE8","SB1","SAH","SAG","SBM","SE6","SC0","SC1","SC7","SC8","SB2","SF1","SD1","SF4","SFF","SFC","SD3","SF5","SB9","SD2","SC5","SC6","SFB","SEK","SEL","SFG","SFH","SFE","SF2","SG1","SX6","SF7","SA8","SA9","SC2","ST3","SX1","SD4","SFI","SAA","SAB","SAC","SAD","SAE","SAF","SEB","SEC","SEE","SEF","SBX","SBZ","SEG","SEH","SEI","SEJ","SEM","SEN","SEO","SF3","SER"},"20080213" )},"Processando atualizações") //"Processando atualizacoes ..."
		UpdFilial1302() //depois de incluir o campo, atualizaremos o conteudo, incluindo "  " ou a filial corrente - caso seja exclusivo
	EndIf   
EndIf


If !File("UPD0511.DAT")
	Processa({|| AuxChkVer({"SE1","SE2","SA6"})},"Processando atualizações 1/2") //"Processando atualizacoes ..."
	Processa({|| RecStatus()},"Processando atualizações 2/2") //"Processando atualizacoes ..."
EndIf

// Novo metodo de verificacao

If !( "." $ cVersaoDic ) // Verifica se era o metodo de controle antigo
	
	If cVersaoDic >= "20050222"
		If !SmExistVer( "20050222" )
			Processa({|| SmAuxChkVer({"SF4"},"20050222" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20050301"
		If !SmExistVer( "20050301" )
			Processa({|| SmAuxChkVer({"SC6"},"20050301" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20050330"
		If !SmExistVer( "20050330" )
			Processa({|| SmAuxChkVer({"SA6","SE1","SB1","SC7","SF1","SF4","SD3","SC5","SF2"},"20050330" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20050418"
		If !SmExistVer( "20050418" )
			Processa({|| SmAuxChkVer({"SA1","SA9"},"20050418" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20050517"
		If !SmExistVer( "20050517" )
			Processa({|| SmAuxChkVer({"SF4"},"20050517" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20050728"
		If !SmExistVer( "20050728" )
			Processa({|| SmAuxChkVer({"SE1","SE2","SE5"},"20050728" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20060703"
		If !SmExistVer( "20060703" )
			Processa({|| SmAuxChkVer({"SA1"},"20060703" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20060704"
		If !SmExistVer( "20060704" )
			Processa({|| SmAuxChkVer({"SD1"},"20060704" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20060712"
		If !SmExistVer( "20060712" )
			Processa({|| SmAuxChkVer({"SC7","SF1"},"20060712" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20061108"
		If !SmExistVer( "20061108" )
			Processa({|| SmAuxChkVer({"SEP"},"20061108" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20061109"
		If !SmExistVer( "20061109" )
			Processa({|| SmAuxChkVer({"SEP"},"20061109" )},"Processando atualizações") //"Processando atualizacoes ..."
			UpdSEP()
		EndIf
	EndIf
	
	If cVersaoDic >= "20061122"
		If !SmExistVer( "20061122" )
			Processa({|| SmAuxChkVer({"SD2"},"20061122" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20061129"
		If !SmExistVer( "20061129" )
			Processa({|| SmAuxChkVer({"SA1"},"20061129" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20061213"
		If !SmExistVer( "20061213" )
			Processa({|| SmAuxChkVer({"SC8"},"20061213" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070104"
		If !SmExistVer( "20070104" )
			Processa({|| SmAuxChkVer({"SA1"},"20070104" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070112"
		If !SmExistVer( "20070112" )
			Processa({|| SmAuxChkVer({"SAF"},"20070112" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070123"
		If !SmExistVer( "20070123" )
			Processa({|| SmAuxChkVer({"SF4","SA1"},"20070123" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070302"
		If !SmExistVer( "20070302" )
			Processa({|| SmAuxChkVer({"SA1"},"20070302" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070314"
		If !SmExistVer( "20070314" )
			Processa({|| SmAuxChkVer({"SE1","SA1"},"20070314" )},"Processando atualizações") //"Processando atualizacoes ..."
			If !lIsRm
				UpdSEA()			
			EndIf
		EndIf
	EndIf
	
	If cVersaoDic >= "20070319"
		If !SmExistVer( "20070319" )
			Processa({|| SmAuxChkVer({"SE5"},"20070319" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070320"
		If !SmExistVer( "20070320" )
			Processa({|| SmAuxChkVer({"SD2","SC6"},"20070320" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070322"
		If !SmExistVer( "20070322" )
			Processa({|| SmAuxChkVer({"SB1"},"20070322" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070327"
		If !SmExistVer( "20070327" )
			Processa({|| SmAuxChkVer({"SA1"},"20070327" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070403"
		If !SmExistVer( "20070403" )
			Processa({|| SmAuxChkVer({"SA1","SA2"},"20070403" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070404"
		If !SmExistVer( "20070404" )
			Processa({|| SmAuxChkVer({"SD3"},"20070404" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070411"
		If !SmExistVer( "20070411" )
			Processa({|| SmAuxChkVer({"SB1","SC1","SC8","SB2","SB9","SD1","SD3","SC2","SC6","SD4","SD2"},"20070411" )},"Processando atualizações") //"Processando atualizacoes ..."
			UpdSAG()
		EndIf
	EndIf
	
	If cVersaoDic >= "20070615"
		If !SmExistVer( "20070615" )
			Processa({|| SmAuxChkVer({"SA1","SF1"},"20070615" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070626"
		If !SmExistVer( "20070626" )
			Processa({|| SmAuxChkVer({"SD2"},"20070626" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	If cVersaoDic >= "20070702"
		If !SmExistVer( "20070702" )
			Processa({|| SmAuxChkVer({"SF2"},"20070702" )},"Processando atualizações") //"Processando atualizacoes ..."
			UPDSF2()
		EndIf
	EndIf
	
   If !lIsRm
		If cVersaoDic >= "20070711"
			If !SmExistVer( "20070711" )
				Processa({|| SmAuxChkVer({"SA1","SE1","SE3","SFE","SEP","SE5","SC7","SFH","SF1","SC5","SFB","SEK","SEL","SF2"},"20070711" )},"Processando atualizações") //"Processando atualizacoes ..."
				UPDSA1()
			EndIf
		EndIf  	
	EndIf
			
	If cVersaoDic >= "20070717"
		If !SmExistVer( "20070717" )
			Processa({|| SmAuxChkVer({"SC6","SD2"},"20070717" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
   
	If !lIsRm
	  	If cVersaoDic >= "20070718"
			If !SmExistVer( "20070718" )
				Processa({|| SmAuxChkVer({"SX5","SE4","SA6","SE1","SE2","SEP","SE5","SE8","SEK","SEL","SEI","SEJ","SEN"},"20070718" )},"Processando atualizações") //"Processando atualizacoes ..."
			EndIf
		EndIf
	EndIf
			
	If cVersaoDic >= "20070720"
		If !SmExistVer( "20070720" )
			If lIsRm
				dbselectarea("SA1")
				SA1->(dbsetorder(1))
				SA1->(dbGotop())
				Processa({|| SmAuxChkVer({"SA1","SE1","SE3","SFE","SEP","SE5","SC7","SFH","SF1","SC5","SFB","SEK","SEL","SF2","SC6","SC8","SD1"},"20070720" )},"Processando atualizações") //"Processando atualizacoes ..."
				UPDSA1()
			Else
				SA1->(dbsetorder(1))
				SA1->(dbGotop())
				While SA1->(!Eof())
					aAdd (cArray,{SA1->A1_PESSOA, SA1->A1_CLIENTE, SA1->A1_FORNEC, SA1->A1_VEND})
					SA1->(dbSkip())
				EndDo
				Processa({|| SmAuxChkVer({"SA1","SC6","SC8","SD1"},"20070720" )},"Processando atualizações") //"Processando atualizacoes ..."
				UPDSA1R()			
			EndIf
		EndIf
	EndIf 

   If !lIsRm
	  	If cVersaoDic >= "20070726"
			If !SmExistVer( "20070726" )
				Processa({|| SmAuxChkVer({"SE4","SA6"},"20070726" )},"Processando atualizações") //"Processando atualizacoes ..."
			EndIf
		EndIf
	
	  	If cVersaoDic >= "20070731"
			If !SmExistVer( "20070731" )
				Processa({|| SmAuxChkVer({"SEQ","SER"},"20070731" )},"Processando atualizações") //"Processando atualizacoes ..."
			EndIf
		EndIf
	EndIf
			
	If cVersaoDic >= "20070806"
		If !SmExistVer( "20070806" )
			Processa({|| SmAuxChkVer({"SD2","SD1","SE1","SC6","SE5","SE2"},"20070806" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf

	If cVersaoDic >= "20070815"
		If !SmExistVer( "20070815" )
			Processa({|| SmAuxChkVer({"SA1"},"20070815" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf

	If cVersaoDic >= "20070817"
		If !SmExistVer( "20070817" )
			Processa({|| SmAuxChkVer({"SF3"},"20070817" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf
	
	If cVersaoDic >= "20070818"
		If !SmExistVer( "20070818" )
			Processa({|| SmAuxChkVer({"SER","SE2"},"20070818" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf
   
   If !lIsRm
		If cVersaoDic >= "20070822"
			If !SmExistVer( "20070822" )
				SX5->( dbSetOrder(1) )
				If SX5->( MsSeek(xFilial("SX5")+"61"+"20") )
					RecLock("SX5",.F.)
					dbDelete()
					MsUnlock()
				EndIf
				Processa({|| SmAuxChkVer({"SE1"},"20070822" )},"Processando atualizações") //"Processando atualizacoes ..."
			EndIf   
		EndIf
	EndIf
		
	If cVersaoDic >= "20070823"
		If !SmExistVer( "20070823" )
			UpdSA12308()
			Processa({|| SmAuxChkVer({"SA1"},"20070823" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf
	
	If cVersaoDic >= "20070829"
		If !SmExistVer( "20070829" )
			Processa({|| SmAuxChkVer({"SE2","SER","SF3"},"20070829" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf
	
	
	If cVersaoDic >= "20070905" //ATUALIZACAO EXECUTADA NO PERIODO QUE A CFOP FOI ALTERADA - FORAM TIRADAS VARIOS REGISTROS QUE POSSUIAM 3 DIGITOS - OS REGISTROS RELACIONADOS COM ELES FICARÃO COM "0000 - SEM CFOP"
		If !SmExistVer( "20070905" )
			Processa({|| SmAuxChkVer({"SFF","SD1","SD2","SFF","SF4"},"20070905" )},"Processando atualizações") //"Processando atualizacoes ..."
			DltTB050907() //apaga todos os dados da tabela de cfop e a cria novamente
			UpdTB050907() //atualiza todos os codigos da tabela de cfop da tabela relacionada
			
		EndIf   
	EndIf
	

	If !lIsRm
		If cVersaoDic >= "20070926"
			If !SmExistVer( "20070926" )
				Processa({|| SmAuxChkVer({"SE2"},"20070926" )},"Processando atualizações") //"Processando atualizacoes ..."
				SE2->(dbGoTop())
				While !SE2->(Eof())
					RecLock("SE2",.F.)
					SE2->E2_CNAB := IIf(Empty(SE2->E2_CNAB),"2",SE2->E2_CNAB)
					MsUnlock()
					SE2->(dbSkip())
				EndDo
			EndIf   
		EndIf	
	
		// Modificacao - Rodrigo Aquino 09/10/2007- não foi modificada nenhuma versão do dicionario
		If !SmExistVer( "20071009" )
			Processa({|| SmAuxChkVer({""},"20071009" )},"Processando atualizações") //"Processando atualizacoes ..."
			SX5->(dbGoTop())   
			SX5->(dbsetorder(1))
			If SX5->(dbseek(xfilial("SX5")+"5811"))
				SX5->(RecLock("SX5",.F.))
				SX5->(dbdelete())
				SX5->(MsUnlock())
			EndIf
	   EndIf
	   
	   If cVersaoDic >= "20071015"
			If !SmExistVer( "20071015" )
				Processa({|| SmAuxChkVer({"SE2"},"20071015" )},"Processando atualizações") //"Processando atualizacoes ..."
			EndIf   
		EndIf	
	EndIf
	
	/* atualizando campo Incide PIS e COFINS nos parametros da TES */	
	If cVersaoDic >= "20080226"
		If !SmExistVer( "20080226" )
			Processa({|| SmAuxChkVer({"SF4"},"20080226" )},"Processando atualizações") //"Processando atualizacoes ..."			
			UpdTES2602() //depois de incluir o campo, atualizaremos o conteudo
		EndIf   
	EndIf

	/* atualizando campos  da SA1 relacionados a limite de credito*/	
	If cVersaoDic >= "20080227"
		If !SmExistVer( "20080227" )
			Processa({|| SmAuxChkVer({"SA1"},"20080227" )},"Processando atualizações") //"Processando atualizacoes ..."			
			UpdSA1Cred() //depois de incluir o campo, atualizaremos o conteudo
		EndIf   
	EndIf       
	
	/* atualizando os campos das tabelas - "CTT","CTJ","SDE","SE1","SE2" */	
	If cVersaoDic >= "20080305"
		If !SmExistVer( "20080305" )
			Processa({|| SmAuxChkVer({"CTT","CTJ","SDE","SE1","SE2"},"20080305" )},"Processando atualizações") //"Processando atualizacoes ..."			
		EndIf   
	EndIf    

	/* atualizando os campos da tabela - "SC5" */		
	If cVersaoDic >= "20080313"
		If !SmExistVer( "20080313" )
			Processa({|| SmAuxChkVer({"SC5"},"20080313" )},"Processando atualizações") //"Processando atualizacoes ..."			
		EndIf   
	EndIf   
	
	/* atualizando os campos das tabelas que possuem algo relacionado com data - Dtos */		
	If cVersaoDic >= "20080326"
		If !SmExistVer( "20080326" )
			Processa({|| SmAuxChkVer({"SE1", "SE2", "SE3", "SEP", "SM2", "SE5", "SE8", "SC0", "SC7", "SF1", "SD1", "SD3", "SD2", "SB9", "SC5", "SEK", "SEL", "SFE", "SF2", "SC2", "SD4", "SDE", "SB7"},"20080326" )},"Processando atualizações") //"Processando atualizacoes ..."			
		EndIf   
	EndIf   
	
	/* atualizando os indices das tabelas de Contas a Pagar e Receber */		
	If cVersaoDic >= "20080404"
		If !SmExistVer( "20080404" )
			Processa({|| SmAuxChkVer({"SE1", "SE2"},"20080404" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf   	
	         
	/* atualizando todos indices das tabelas - atualizacoes encontradas no treinamento de Maio 08 */		
	If cVersaoDic >= "20080513"
		If !SmExistVer( "20080513" )
			Processa({|| SmAuxChkVer(FAllTables(),"20080513" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf

	/* atualizando todos indices das tabelas - Versao com Filial - 02/06/2008 */		
	If cVersaoDic >= "20080602"
		If !SmExistVer( "20080602" )
			Processa({|| SmAuxChkVer(FAllTables(),"20080602" )},"Processando atualizações") //"Processando atualizacoes ..."
			UpdSEFilO({"SE1", "SE2", "SE5", "SE3", "SEN", "SER"})
		EndIf   
	EndIf

	/* atualizando da tabela SB1* - Criacao do campo descrição auxiliar no cadastro de produto */
	If cVersaoDic >= "20080606"
		If !SmExistVer( "20080606" )
			Processa({|| SmAuxChkVer({"SB1"},"20080606" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf
	
	/* atualizando tabela SD9/SF1/SF2 para Controle de Numeração de Documentos - 10/06/2008 */	
	If cVersaoDic >= "20080610"
		If !SmExistVer( "20080610" )
			Processa({|| SmAuxChkVer({"SD9","SF1","SF2"},"20080610" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf

	/* atualizando tabela SF1/SD1/SF2/SD2/SD9 para Disponibilizar campos referentes a impostos (valor e base) nos Documentos de Entrada e Saida - 11/06/2008 */	
	If cVersaoDic >= "20080611"
		If !SmExistVer( "20080611" )
			Processa({|| SmAuxChkVer({"SF1","SD1","SF2","SD2","SD9"},"20080611" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf	

	/* atualizando tabela SC9/SC6 - 18/06/2008 */			
	If cVersaoDic >= "20080618"
		If !SmExistVer( "20080618" )
			Processa({|| SmAuxChkVer({"SC9","SC6"},"20080618" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf	
	
	/* atualizando tabela CTT/SED/SA6/SA1/SB1/SC2/CTJ - 30/06/2008 */			
	If cVersaoDic >= "20080630"
		If !SmExistVer( "20080630" )
			Processa({|| SmAuxChkVer({"CTT","SED","SA6","SA1","SB1","SC2","CTJ","SF4","SC7","SC6","SB7","SE1","SE2","SE3","SE5","SEA","SEN","SER"},"20080630" )},"Processando atualizações") //"Processando atualizacoes ..."
			//Deleta pergunta para criar novamente
			FDelSX1("M1A200")
			//Atualiza campo ATIVO no cadastro de Pessoa e Produto
			FAtuAti()
			//Altera estrutura do CADFIL
			FVerCadFil()
			//Atualiza Estado EX no SA8
			FAtuSA8()
			//Atualiza campo de Frete ICM no SF4
			FAtuFre()
		EndIf   
	EndIf		

	/* atualizando todos indices das tabelas - atualizacoes release 1.1 */		
	If cVersaoDic >= "20080825"
		If !SmExistVer( "20080825" )
			Processa({|| SmAuxChkVer(FAllTables(),"20080825" )},"Processando atualizações") //"Processando atualizacoes ..."
			FVerCadFil()
		EndIf   
	EndIf

	/* atualizando tabelas SE1/SE2/SE5/SF1 */		
	If cVersaoDic >= "20080910"
		If !SmExistVer( "20080910" )
			Processa({|| SmAuxChkVer({"SE1","SE2","SE5","SF1"},"20080910" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf

	/* atualizando tabelas SF2 - campo F2_EST */		
	If cVersaoDic >= "20080916"
		If !SmExistVer( "20080916" )
			Processa({|| SmAuxChkVer({"SF2"},"20080916" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf   
	EndIf
	
		/* atualizando tabela  - 24/09/2008 - Atualização 17  */
	If cVersaoDic >= "20080924"
		If !SmExistVer( "20080924" )
			Processa({|| SmAuxChkVer(FAllTables(),"20080924" )},"Processando atualizações") //"Processando atualizacoes ..."
			//Atualiza campo C5_ORIGEM para Pedido de Venda
			FAtuOriSC5()
			//Apenda campos de FATURA no layout de impressão
			FAtuLayFat()
			FDelSX1("EXPNFS")
			FRetSF4()
			FAtuSAG()
		EndIf   
	EndIf
		
	//NFP e Fiscal
	If cVersaoDic >= "20081001"
		If !SmExistVer( "20081001" )
			Processa({|| SmAuxChkVer({"SFZ"},"20081001" )},"Processando atualizações")  //"Processando atualizacoes ..."
			FClose(FCreate("flagsf3.txt"))
			FAltSF3SFZ()			
			FErase("flagsf3.txt")
			FVerCompar()
			Processa({|| SmAuxChkVer({"SF2","SF1","SF3","SFT","SF4","SX5","SA1","SC5"},"20081001" )},"Processando atualizações") //"Processando atualizacoes ..."
			FAtuLvrTes()
			Select("SFT")
			Select("SF3")
			Select("SX5")
		EndIf   
	EndIf

	//B2_QAtu
	If cVersaoDic >= "20081114"
		If !SmExistVer( "20081114" )
			Processa({|| SmAuxChkVer({"SC6"},"20081114" )},"Processando atualizações")  //"Processando atualizacoes ..."
		EndIf   
	EndIf
	
	//Verifica inconsistências na base quanto a existir rateio no SDE e nao existir o título
	If cVersaoDic >= "20081201"
		If !SmExistVer( "20081201" )
			//Somente para criar o UP
			Processa({|| SmAuxChkVer({"SE1"},"20081201" )},"Processando atualizações")  //"Processando atualizacoes ..."
			Processa({|| FAtuRateio()},"Processando atualizações")  //"Processando atualizacoes ..."
		EndIf
	EndIf	

	/* atualizando tabela  - R2  */
	If cVersaoDic >= "20081209"
		If !SmExistVer( "20081209" )
			Processa({|| SmAuxChkVer(FAllTables(),"20081209" )},"Processando atualizações") //"Processando atualizacoes ..."
			FAtuSAG()//CORREÇÃO DO Controle de qualidade, Path-Anterior
			FAtuSF4()			
			FDelSX1("M4M010")
			FDelSX1("IMP_NF")
			FDelSX1("M1C170")
			FDelSX1("M200FI")
			FDelSX1("M210FI")
			aPerg := {;
			{"IMP_NF","01","Documento de       ?","¨De Factura        ?","From Document      ?","mv_ch1","C",6,0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
			{"IMP_NF","02","Ate o Documento    ?","¨A  Factura        ?","To Document        ?","mv_ch2","C",6,0,0,"G","","mv_par02","","","",Replicate("Z",6),"","","","","","","","","","","","","","","","","","","","",""},;
			{"IMP_NF","03","Serie              ?","¨Serie             ?","Series             ?","mv_ch3","C",3,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""},;
			{"IMP_NF","04","Tipo de NF         ?","Tipo               ?","Invoice Type       ?","mv_ch4","N",1,0,1,"C","","mv_par04","Entrada","Entrada","Inflow","","","Saida","Salida","Outflow","","","","","","","","","","","","","","","","",""},;
			{"IMP_NF","05","Modelo NF          ?","Modelo NF          ?","Modelo NF          ?","mv_ch5","C",3,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SAD"},;
			{"IMP_NF","06","Visualiza LP       ?","Visualiza LP       ?","Visualiza LP       ?","mv_ch6","N",1,0,1,"C","","mv_par06","Não","No","No","","","Sim","Sim","Yes","","","","","","","","","","","","","","","","",""},;
			{"IMP_NF","07","LP Default         ?","LP Default         ?","LP Default         ?","mv_ch7","C",3,0,0,"G","ExistCpo('CVA').And.FValLPAtiv(Mv_Par07,'2')","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","VA2"}}			
			CreateSX1(aPerg)
		EndIf   
	EndIf  

	/*Correcoes de impostos da NFe.*/
	If cVersaoDic >= "20090129"
		If !SmExistVer( "20090129" )
			Processa({|| SmAuxChkVer({"SB1","SF4","SX5"},"20090129" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
    
	//Mashup ST
	If !lIsRm
		If cVersaoDic >= "20090208"
			If !SmExistVer( "20090208" )
				Processa({|| SmAuxChkVer({"SA1"},"20090208" )},"Processando atualizações") //"Processando atualizacoes ..."
				//Atualiza campo A1_TPCGC
				FSA1020809()
			EndIf
		EndIf
	EndIf
		
	/*Patch 28.*/
	If cVersaoDic >= "20090209"
		If !SmExistVer( "20090209" )
			Processa({|| SmAuxChkVer({"SF4"},"20090209" )},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf

	/*Controle de lote*/
	If cVersaoDic >= "20090203"
		If !SmExistVer( "20090203" )
			Processa({|| SmAuxChkVer(FAllTables(),"20090203" )},"Processando atualizações") //"Processando atualizacoes ..."
			FDelSX1("M3M100")
			FAtuLote()		
		EndIf
	EndIf
	
	/*Patch 34 Formulas e diversos */
	If cVersaoDic >= "20090325"
		If !SmExistVer( "20090325" )
			Processa({|| SmAuxChkVer({"SM4","SD4","SC5","SC6","SF2","SD2"},"20090325")},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf	

	/*Patch 35 Veículo no PDV e NFS */
	If cVersaoDic >= "20090406"
		If !SmExistVer( "20090406" )
			Processa({|| SmAuxChkVer({"SC5","SF2"},"20090406")},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf	

	/*Patch 37*/
	If cVersaoDic >= "20090413"
		If !SmExistVer( "20090413" )
			Processa({|| SmAuxChkVer({"SD1","SD2","SE1","SC4","SC5","SC6","SC8"},"20090413")},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf	

	/*Patch 40 - CONTAS A PAGAR e CONTAS A RECEBER - CONSISTENCIA DAS PK*/
	If cVersaoDic >= "20090428"
		If !SmExistVer( "20090428" )
			Processa({|| SmAuxChkVer({"SE1","SE2"},"20090428")},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf	

	/*Patch 43 - Aumento de casas decimais de Custo e Saldo*/
	If cVersaoDic >= "20090505"
		If !SmExistVer( "20090505" )
			Processa({|| SmAuxChkVer({"SB2","SD1","SC8","SD2","SC6","SC1","SD3","SC4","SG1","SC2","SD4","SB7","SC9","SB6","SA5","SB1","SBY","SB9","SBX","SDE","SB4"},"20090505")},"Processando atualizações") //"Processando atualizacoes ..."
		EndIf
	EndIf
	
	/*Unificação First e Santander.*/
	If cVersaoDic >= "20090601"     
		If !SmExistVer( "20090601" )
			Processa({|| SmAuxChkVer(FAllTables(),"20090601")},"Processando atualizações") //"Processando atualizacoes ..."
			//Atualiza informações do Mashup
			FAtuMashup()
			//RefreshRate no INI
			GIniRefRat()
		EndIf
	EndIf	 
		
	/*Patch 53 - Atualização*/
	If cVersaoDic >= "20090619"
		If !SmExistVer( "20090619" )
			Processa({|| SmAuxChkVer({"SEA","SD3","SA1","SE1","SB1","SX5","SC6","SXV","SDE"},"20090619")},"Processando atualizações") //"Processando atualizacoes ..."
			//Atualização do SEA
			FSEAcomSC5()
			//Atualização do SDE
			FSDEcomSF2()
		EndIf
	EndIf
		
EndIf

Return



Function RecStatus()

ProcRegua(SE1->(LastRec())+SE2->(LastRec()))

dbSelectArea("SE1")
dbGotop()
While !Eof()
	RecLock("SE1",.F.)
	SE1->E1_STATUS  := If(SE1->E1_SALDO>0," ","1")
	MsUnlock()
	IncProc()
	dbSkip()
End

dbSelectArea("SE2")
dbGotop()
While !Eof()
	RecLock("SE2",.F.)
	SE2->E2_STATUS  := If(SE2->E2_SALDO>0," ","1")
	MsUnlock()
	IncProc()
	dbSkip()
End


Return


Function AuxChkVer(aAlias)
Local nx


Private cMessage := ""
Private aErase := {}

ProcRegua(Len(aAlias))

For nx := 1 to Len(aAlias)
	IncProc()
	X31UpdTable(aAlias[nx])
Next
cFile			:= "ATUALIZACAO FIRST 8 05-11-2004 NAO APAGAR"
nHandFile	:= MSfCreate("UPD0511.DAT")
fWrite(nHandFile,cFile,Len(cFile))
fClose(nHandFile)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SmAuxChkVer³ Autor ³ Sergio Silveira      ³ Data ³22/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa as atualizacoes do dicionario e grava o           ³±±
±±³          ³ arquivo de controle                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpC2 := SmAuxChkVer( ExpC1 )                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Versao do dicionario                               ³±±
±±³          ³ ExpC2 = Numero do registro                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SmAuxChkVer( aAlias, cVersaoDic )

Local cFile     := ""

Local nX        := 0
Local nHandFile := 0
Local aUsers    := GetUserInfoArray()

Private cMessage := ""
Private aErase := {}

//Matar WF
FKillWF(1,aUsers,Nil)

ProcRegua(Len(aAlias))

// Processa as atualizacoes do dicionario

For nX := 1 to Len(aAlias)
	IncProc()
	X31UpdTable(aAlias[nx])
Next nX

// Grava o arquivo de controle

cFile			:= "ATUALIZACAO FIRST 8 " + Substr( cVersaoDic,7,2) + "-" + Substr( cVersaoDic,5,2) + "-" + Substr( cVersaoDic,3,2) + " NAO APAGAR"
nHandFile	:= MSfCreate( SmVerFName( cVersaoDic ) )
fWrite(nHandFile,cFile,Len(cFile))
fClose(nHandFile)

//Habilitar WF
FKillWF(2,aUsers,Nil)

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SmExistVer ³ Autor ³ Sergio Silveira      ³ Data ³22/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica a existencia do arquivo de controle conforme a    ³±±
±±³          ³ versao                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpL1 := SmExistVer( ExpC1 )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Versao do dicionario                               ³±±
±±³          ³ ExpL1 = Retorno logico                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SmExistVer( cVersaoDic )

Local lRet := File( SmVerFName( cVersaoDic ) )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SmVerFName³ Autor ³ Sergio Silveira       ³ Data ³22/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o nome do arquivo de controle de atualizacao do    ³±±
±±³          ³ dicionario                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpC2 := SmVerFName( ExpC1 )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Versao do dicionario                               ³±±
±±³          ³ ExpC2 = Numero do registro                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SmVerFName( cVersaoDic )

Local cFileName := "UP" + SubStr(cVersaoDic,7,2) + SubStr(cVersaoDic,5,2) + SubStr(cVersaoDic,3,2) + ".DAT"

Return( cFileName )





Function ChkSAC()

Local aSAC	:= {}
Local nX

dbSelectArea("SAC")
DbSetOrder(1)

Aadd(aSAC,{"00",STR0019})  //"Tributada Integralmente"
Aadd(aSAC,{"10",STR0020})  //"Tributada,c/cobr. ICMS por substituicao trib."
Aadd(aSAC,{"20",STR0021})  //"Com reducao de Base de Calculo"
Aadd(aSAC,{"30",STR0022})  //"Isenta ou nao Tributada,c/cobr.por subs.trib."
Aadd(aSAC,{"40",STR0023})  //"Isenta"
Aadd(aSAC,{"41",STR0024}) //"Nao tributada"
Aadd(aSAC,{"50",STR0025})   //"Com suspensao"
Aadd(aSAC,{"51",STR0026})   //"Diferimento"
Aadd(aSAC,{"60",STR0027})   //"ICMS cobrado anteriormente por subst.trib."
Aadd(aSAC,{"70",STR0028})   //"Com red.da base de calc.e cobrado ICMS por subst.trib."
Aadd(aSAC,{"90",STR0029})   //"Outras"


For nX := 1 to len(aSAC)
	If !dbSeek(xFilial("SAC")+aSAC[nX][1])
		RecLock("SAC",.T.)
		SAC->AC_FILIAL  := Iif(Empty(SAC->AC_FILIAL),xFilial("SAC"),SAC->AC_FILIAL)
		SAC->AC_COD	    := Iif(Empty(SAC->AC_COD),aSAC[nX][1],SAC->AC_COD)
		SAC->AC_DESCRI	 := Iif(Empty(SAC->AC_DESCRI),aSAC[nX][2],SAC->AC_DESCRI)
		MsUnlock()
	EndIf
Next

Return


Function X31UpdTable(cChave,lEraseIdx)

Local aArqStru
Local aSX3Stru
Local cDriver := __cRDD
Local lNeedTruncate
Local cArquivo
Local cArqBackup
Local cArqMemoCDX
Local cFileNoExt
Local cSvAlias := Alias()
Local nI 		:= 0

cArquivo := SDPath(cChave) + cChave
cArquivo := RetArq(cDriver,cArquivo,.t.)
cFileNoExt := FileNoExt(cArquivo)
cArqMemoCDX	:= ""


If MsFile(cArquivo,,cDriver)
	X31Message(STR0002+cChave)  //"Comparando estrutura da tabela "
	If Select(cChave) > 0
		(cChave)->(DbCloseArea())
	EndIf
	
	If X31OpenDbf(cDriver,cArquivo,"TMP",.F.,.F.)
		//monta estrutura baseado no SX3
		// aqui
		aSX3Stru := FixFldList(cChave)
		For ni := 1 To Len(aSX3Stru)
			If aSX3Stru[ni] == NIL
				Exit
			ElseIf aSX3Stru[ni][13]	//retira do vetor se o campo for virtual
				Adel(aSX3Stru,ni)
				ni--
				lResize := .T.
			Else
				Asize(aSX3Stru[ni],4)	//redimensiona o vetor este ter somente as informacaos para criacao de campo
			EndIf
		Next
		
		//guarda estrutura atual do arquivo
		DbSelectArea("TMP")
		aArqStru := DbStruct()
		
		//compara estruturas e verifica se precisa truncar algum campo
		If X31CompStru(aSX3Stru,aArqStru,@lNeedTruncate,cDriver == "TOPCONN")
			X31Message(STR0003+cChave)  //"Preparando backup "
			
			//deleta indice e fecha o arquivo
			DbSelectArea("TMP")
			X31IndErase(cChave,cFileNoExt,cDriver)
			lEraseIdx := .F.
			
			//apaga backup anterior //aqui
			cArqBackup := cFileNoExt + ".#DB"
			cArqBackup := RetArq(cDriver,cArqBackup,.F.)
			If MsFile(cArqBackup,,cDriver)
				__lError := !X31Erase(cArqBackup,cDriver)
			EndIf
			
			If __lError
				X31Message(STR0004+cChave,.T.)  //"Não foi possível apagar o backup anterior da tabela "
			Else
				//backup do arquivo .FPT
				If !("TOP" $ cDriver ) .and. !("BTV" $ cDriver)
					If File(cFileNoExt + ".#FP")
						X31Erase(cFileNoExt + ".#FP",cDriver)
					EndIf
					If File(cFileNoExt + ".FPT")
						If X31CopyFile(cFileNoExt + ".FPT",cFileNoExt + ".#FP")
							cArqMemoCDX	:= FileNoExt(AllTrim(SDPath(cChave)) + CriaTrab(,.F.))
						EndIf
					EndIf
				EndIf
				
				If X31CopyFile(cArquivo,cArqBackup,cDriver)
					
					//se tiver Memo e for CDX copia para um arquivo de trabalho
					If !Empty(cArqMemoCDX)
						If X31CopyFile(cFileNoExt + ".DBF",cArqMemoCDX + ".DBF")
							X31CopyFile(cFileNoExt + ".FPT",cArqMemoCDX + ".FPT")
							cArqBackup := cArqMemoCDX + ".DBF"
						EndIf
					EndIf
					
					//deleta arquivo atual
					If X31Erase(cArquivo,cDriver)
						//delete .FPT
						If !Empty(cArqMemoCDX)
							__lError := !X31Erase(cFileNoExt + ".FPT")
							If __lError
								X31Message(STR0005+cFileNoExt + ".FPT",.T.) //"Não foi possível apagar "
							EndIf
						EndIf
					Else
						X31Message(STR0005+cArquivo,.T.)  //"Não foi possível apagar "
						__lError := .T.
					EndIf
					
					If !__lError
						//cria arquivo com a nova estrutura
						If MsCreate(cArquivo,aSX3Stru,cDriver)
							X31Message(STR0006+cChave)  //"Recriando tabela "
							X31Append(cArquivo,cArqBackup,cDriver,lNeedTruncate,aArqStru,aSX3Stru, cChave)
							
							If !__lError
								X31Message(STR0007+cChave)  //"Finalizado atualização da tabela "
								DbCommitAll()
								
								If __lInX31
									//apagar backup ao fim da atualizacao
									If !Empty(cArqMemoCDX)
										Aadd(aErase,{FileNoExt(cArqBackup) + '.DBF',NIL})
										Aadd(aErase,{FileNoExt(cArqBackup) + '.FPT',NIL})
										cArqBackup := FileNoExt(cArquivo) + '.#DB'
										cArqBackup := RetArq(cDriver,cArqBackup,.F.)
									EndIf
									
									Aadd(aErase,{cArqBackup,cDriver})
									If !Empty(cArqMemoCDX)
										Aadd(aErase,{FileNoExt(cArqBackup) + '.#FP',cDriver})
									EndIf
								EndIf
							EndIf
						Else
							X31Message(STR0008+cChave,.T.) //"Não foi possível criar a nova estrutura da tabela "
							__lError := .T.
						EndIf
					EndIf
				Else
					X31Message(STR0009+cChave,.T.)  //"Não foi possível gerar o backup da tabela "
					__lError := .T.
				EndIf
			Endif
		Else
			X31Message(STR0010+cChave)  //"Não foi necessário alterar a estrutura da tabela "
		EndIf
		
		If Select("TMP") > 0
			DbSelectArea("TMP")
			DbCloseArea()
		EndIf
	EndIf
EndIf

If !Empty(cSvAlias)
	DbSelectArea(cSvAlias)
EndIf
Return


Static Function X31Message(cMsg,lShow,lClean,lCRLF,lTrace)

DEFAULT lShow := .F.
DEFAULT lClean := .F.
DEFAULT cMsg := ""
DEFAULT lCRLF := .T.
DEFAULT lTrace := .T.

If __lInX31
	lClean := If(lClean,lClean,Len(cMessage) > 1024)
	
	If lShow
		MsgInfo(cMsg)
	EndIf
	If lClean
		cMessage := ""
	EndIf
	cMsg += If(lCRLF,CRLF,"")
	cMessage += cMsg
EndIf
If lTrace
	__cTrace += cMsg
EndIf
Return

Static Function X31OpenDbf(cDriver,cArq,cAlias,lShared,lReadOnly,lHelp)
Local lRet

DEFAULT lHelp := .T.

lRet := MsOpenDbf(.T.,cDriver,cArq,cAlias,lShared,lReadOnly,.F.,.F.)
If !lRet .and. lHelp
	__lError := .T.
	X31Message(STR0011 + Upper(cArq) + If(lShared," .",STR0012),.T.)  //"Não foi possível abrir "###" exclusivo."
EndIf
Return lRet


Function X31CompStru(aTarget,aSource,lTruncate,lTop)
Local nI		:= 0
Local nJ		:= 0
Local nPos		:= 0
Local lUnlike	:= .F.
Local nIntS, nIntT

lTruncate	:= .F.

For nI := 1 To Len( aTarget )
	
	nPos := Ascan( aSource, { |x| AllTrim( x[1] ) == AllTrim( aTarget [nI][1]) } )
	
	If ( nPos == 0 )
		lUnlike	:= .T.
	Else
		nIntS := aSource[nPos,3]-aSource[nPos,4]
		nIntT := aTarget[ni,3]-aTarget[ni,4]
		If aSource[npos,2] != "N"
			nIntS := aSource[nPos,3]
		EndIf
		If aTarget[ni,2] != "N"
			nIntT := aTarget[ni,3]
		EndIf
		If ( aSource [nPos][2] == aTarget[nI][2] )
			If nIntT == nIntS
				If ( aSource [nPos][4] <> aTarget[nI][4] )
					lUnlike	:= .T.
				EndIf
			Else
				If ( nIntS > nIntT )
					If !lTop .or. aTarget[ni][2] != "N"
						lTruncate := .T.
					EndIf
				EndIf
				lUnlike	:= .T.
			EndIf
		Else
			lUnlike	:= .T.
			lTruncate := .T.
		EndIf
	EndIf
	
	If ( lUnlike )
		Exit
	EndIf
Next

If ( ! lUnlike )
	For nI := 1 To Len( aSource )
		nPos := Ascan( aTarget, { |x| AllTrim( x[1] ) == AllTrim( aSource [nI][1]) } )
		If ( nPos == 0 )
			lUnLike := .T.
		EndIf
	Next
EndIf
Return( lUnlike )


Function X31IndErase(cAlias,cArq,cDriver)
Local lClose := .T.

If cDriver <> "TOPCONN"
	If cDriver == "BTVCDX"
		BTVDropIdxs()
	Else
		If (cDriver == "DBFCDX" .and. "CTREE" $ RealRdd()) .or. cDriver == "CTREECDX"
			CTreeDelIdx()
		Else
			lClose := .F.
			DbCloseArea()
			Ferase(cArq+RetIndExt())
		EndIf
	EndIf
EndIf

If lClose
	DbCloseArea()
EndIf
Return


Function X31Erase(cFile,cDriver)
Local lOk := .F.

DEFAULT cDriver		:= 'NONE'

If cDriver <> 'NONE'
	cFile := X31Ext(cFile,cDriver)
EndIf

If cDriver == 'NONE'
	lOk := (FErase(cFile) == 0)
Else
	lOk := MsErase(cFile,,cDriver)
EndIf
Return lOk


Static Function X31CopyFile (cSource,cTarget,cDriver)
Local lOk	:= .F.

If cDriver == NIL
	lOk	:= __CopyFile(cSource,cTarget)
Else
	cSource := UpdExt(cSource,cDriver)
	cTarget := UpdExt(cTarget,cDriver)
	lOk := MsCopyFile(cSource,cTarget)
EndIf
Return lOk


Static Function X31Append(cArquivo,cArqBackup,cDriver,lTruncate,aArqStru,aSX3Stru,cChave)
Local uResult
Local nJ
Local nNewPos
Local nMax
Local cResult

If lTruncate
	If X31OpenDbf(cDriver,cArquivo,"NEW",.F.,.F.) .and. ;
		X31OpenDbf(cDriver,cArqBackup,"OLD",.F.,.F.)
		
		//copiado do atualizador de versao
		DbSelectArea('OLD')
		DbGoTop()
		While ( !Eof() )
			DbSelectArea('NEW')
			DbAppend(.F.)
			
			For nJ := 1  To Len(aArqStru)    //Do OLD
				nNewPos := AScan(aSX3Stru,{|x| Alltrim(x[1]) == Alltrim(aArqStru[nJ,1])})
				
				If ( nNewPos > 0 )
					uResult := OLD->(FieldGet (nJ))
					
					If ( aArqStru[nJ,2] == aSX3Stru[nNewPos,2] ) .And. ( aArqStru[nJ,3] == aSX3Stru[nNewPos,3] ) .And. ( aArqStru[nJ,4] == aSX3Stru[nNewPos,4] )
						NEW->(FieldPut(nNewPos,uResult))
					Else
						If ( ValType(uResult) == 'D' )
							cResult := Dtos(uresult)
						ElseIf ( ValType(uResult) == 'L' )
							cResult := Iif(uResult, '1', '0')
						ElseIf ( ValType(uResult) == 'N' )
							cResult := AllTrim( Str(uResult, aArqStru[nJ][3],aArqStru[nJ][4]) )
						Else
							cResult := uResult
						EndIf
						
						If ( aSx3Stru[nNewPos,2] == 'D' )
							uResult := Stod( cResult )
						ElseIf ( aSx3Stru[nNewPos,2] == 'L' )
							uResult := ( Val(cResult) <> 0 )
						ElseIf ( aSx3Stru[nNewPos,2] == 'N' )
							nMax := aSX3Stru[nNewPos,3]
							
							If ( aSX3Stru[nNewPos,4] > 0 )
								nMax -= (aSX3Stru[nNewPos,4]+1)
							EndIf
							
							nMax := (10 ** nMax)
							uResult := Val(cResult)
							
							If ( uResult > nMax )
								uresult := 0
							EndIf
						Else
							If ( aSX3Stru[nNewPos,3] < aArqStru[nJ,3] )
								uResult := Subs(cresult, 1, aSX3Stru[nNewPos,3])
							Else
								uresult := cResult
							EndIf
						EndIf
					EndIf
					NEW->(FieldPut(nNewPos,uresult))
				EndIf
			Next
			MsRUnlock()
			DbSelectArea("OLD")
			DbSkip()
		End
	EndIf
Else
	If X31OpenDbf(cDriver,cArquivo,"NEW",.F.,.F.) .and. ;
		X31CanOpen(cDriver,cArqBackup)
		
		DbSelectArea('NEW')
		If !MsAppend(cArquivo,cArqBackup)
			X31Message(STR0013+cChave,.T.)  //"Não foi possível criar a nova tabela "
			__lError := .T.
		EndIf
	EndIf
EndIf

If Select('OLD') > 0
	OLD->(DbCloseArea())
EndIf

If Select('NEW') > 0
	NEW->(DbCloseArea())
EndIf
Return



Static Function X31CanOpen(cDriver,cFile)
Local lOk := .F.
Local cAlias := Alias()

If MsFile(cFile,,cDriver)
	lOk := X31OpenDbf(cDriver,cFile,'_TMPXWY',.F.,.F.)
	If lOk
		DbCloseArea()
	EndIf
EndIf

If !Empty(cAlias)
	DbSelectArea(cAlias)
EndIf
Return lOk


Static Function X31Ext(cArq,cDriver)
DEFAULT cDriver := 'DBFCDX'

If cDriver == 'TOPCONN'
	If '\' $ cArq
		cArq := Subs(cArq,Rat('\',cArq) + 1)
	EndIf
	cArq := StrTran(cArq,'.#DB','BKP')
	If '.' $ cArq
		cArq := Subs(cArq,1,At('.',cArq) - 1)
	EndIf
ElseIf cDriver == 'BTVCDX'
	cArq := StrTran(cArq,'.#DB','.#DT')
	cArq := StrTran(cArq,'.DBF','.DAT')
	If !('.' $ cArq)
		cArq := AllTrim(cArq) + '.DAT'
	EndIf
Else
	If !('.' $ cArq)
		cArq := AllTrim(cArq) + '.DBF'
	EndIf
EndIf
Return Upper(cArq)

Function UpdExt ( cArq, cDriver )
DEFAULT cDriver := 'DBFCDX'

If ( cDriver == 'TOPCONN' )
	
	If ( '\' $ cArq )
		cArq := Subs( cArq, Rat( '\', cArq ) + 1 )
	EndIf
	
	cArq := StrTran( cArq, '.#DB', 'BKP' )
	
	If ( '.' $ cArq )
		cArq := Subs( cArq, 1, At( '.', cArq ) - 1 )
	EndIf
	
ElseIf ( cDriver == 'BTVCDX' )
	
	cArq := StrTran( cArq, '.#DB', '.#DT' )
	cArq := StrTran( cArq, '.DBF', '.DAT' )
	
	If ! ( '.' $ cArq )
		cArq := AllTrim( cArq ) + '.DAT'
	EndIf
	
ElseIf ( cDriver == 'CTREECDX' )
	
	cArq := StrTran( cArq, '.#DB', '.#DT' )
	cArq := StrTran( cArq, '.DBF', '.DTC' )
	
	If ! ( '.' $ cArq )
		cArq := AllTrim( cArq ) + '.DTC'
	EndIf
	
Else
	
	If ! ( '.' $ cArq )
		cArq := AllTrim( cArq ) + GetDbExtension()
	EndIf
	
EndIf

Return( Upper( cArq ) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSEP     ³ Autor ³ Marcelo Custodio     ³ Data ³09/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campos criados no arquivo SEP pelo dicionario de  ³±±
±±³          ³ 09/11                                         c            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSEP()

dbSelectArea("SEP")

//Verifica se os campos existem
If SEP->( FieldPos("EP_FLAGPAR") ) > 0 .And. SEP->( FieldPos("EP_PARCELA") ) > 0
	
	dbSetOrder(1)
	
	While !SEP->(Eof())
		
		RecLock("SEP",.F.)
		SEP->EP_FLAGPAR := Iif(Empty(SEP->EP_FLAGPAR),"2",SEP->EP_FLAGPAR)//Nao
		SEP->EP_PARCELA := IIf(Empty(SEP->EP_PARCELA),"01",SEP->EP_PARCELA)//Padrao, 01
		MsUnlock()
		SEP->( dbSkip() )
		
	EndDo
	
EndIf

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSEA     ³ Autor ³ Fabio Alves          ³ Data ³14/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campos criados no arquivo SEA pelo dicionario de  ³±±
±±³          ³ 05/03/2007                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSEA()

dbSelectArea ("SEA")

dbSetOrder (1)
If SC5->C5_NUMNF == SE1->E1_NUM
	Reclock ("SEA",.F.)
	SEA->EA_DESCRI := IIf(Empty(SEA->EA_DESCRI),SE1->E1_DESCRI,SEA->EA_DESCRI)
	MsUnlock()
	dbSelectArea ("SEA")
	dbSkip()
EndIf
return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSAG     ³ Autor ³ Fabio Alves Silva    ³ Data ³11/04/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campos criados no arquivo SAG pelo dicionario de  ³±±
±±³          ³ 11/04/2007                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSAG()

dbSelectArea("SAG")
dbSetOrder(1)

//Verifica se os campos existem
If SAG->( FieldPos("AG_LOCAL") ) > 0 .And. SAG->( FieldPos("AG_DESCRI") ) > 0
	
	dbSelectArea ("SB1")
	dbSetOrder (1)
	
	SAG->( dbSetOrder(1) )
	
	While !SB1->(Eof())
		SAG->( dbGoTop() )
		If !SAG->(dbSeek(xFilial("SAG")+SB1->B1_LOCAL)) 
			Reclock ("SAG",.T.)
			SAG->AG_FILIAL := Iif(Empty(SAG->AG_FILIAL),xFilial("SAG"),SAG->AG_FILIAL)
			SAG->AG_LOCAL  := Iif(Empty(SAG->AG_LOCAL),SB1->B1_LOCAL,SAG->AG_LOCAL)
			SAG->AG_DESCRI := Iif(Empty(SAG->AG_DESCRI),STR0030+SB1->B1_LOCAL,SAG->AG_DESCRI)
			MsUnlock()
		Endif
		SB1->(dbSkip())
	End
	
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSF2     ³ Autor ³ Fabio Alves Silva    ³ Data ³02/07/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campos criados no arquivo SF2 pelo dicionario de  ³±±
±±³          ³ 02/07/2007                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSF2()

dbselectarea("SF2")
SF2->(dbsetorder(1))
SF2->(dbGotop())
While SF2->(!Eof())
	If !Empty(SF2->F2_DOC)
		Reclock("SF2",.F.)
		SF2->F2_STATUS:= IIf(Empty(SF2->F2_STATUS),"1",SF2->F2_STATUS)
		Msunlock()
	Endif
	SF2->(dbSkip())
End
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSA1     ³ Autor ³ Fabio Alves Silva    ³ Data ³11/07/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campos criados no arquivo SA1 pelo dicionario de  ³±±
±±³          ³ 11/07/2007                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSA1()
dbselectarea("SA1")
SA1->(dbsetorder(1))
SA1->(dbGotop())

While SA1->(!Eof())
	
	Reclock("SA1",.F.)
	SA1->A1_CLIENTE := IIf(Empty(SA1->A1_CLIENTE),Iif(SA1->A1_IDENT=="1","S","N"),SA1->A1_CLIENTE)
	SA1->A1_FORNEC  := IIf(Empty(SA1->A1_FORNEC),Iif(SA1->A1_IDENT =="2","S","N"),SA1->A1_FORNEC)
	SA1->A1_VEND    := IIf(Empty(SA1->A1_VEND),Iif(SA1->A1_IDENT=="3","S","N"),SA1->A1_VEND)
	MsUnlock()
	SA1->(dbSkip())
EndDo
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSA1R     ³ Autor ³ Fabio Alves Silva    ³ Data ³11/07/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campos criados no arquivo SA1 pelo dicionario de  ³±±
±±³          ³ 19/07/2007                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSA1R()
Local nx 

dbselectarea("SA1")
SA1->(dbsetorder(1))
SA1->(dbGotop())

For nx:= 1 to len (cArray)

    Reclock ("SA1",.F.)	
	If cArray [nx][2] == "S"     
		SA1->A1_CLIENTE := IIf(Empty(SA1->A1_CLIENTE),"S",SA1->A1_CLIENTE)
	Else
		SA1->A1_CLIENTE := IIf(Empty(SA1->A1_CLIENTE),"N",SA1->A1_CLIENTE)
	EndIf	
	
	If cArray [nx][3] == "S"
		SA1->A1_FORNEC := IIf(Empty(SA1->A1_FORNEC),"S",SA1->A1_FORNEC)
	Else
		SA1->A1_FORNEC := IIf(Empty(SA1->A1_FORNEC),"N",SA1->A1_FORNEC)
	EndIf 	
	
	If cArray [nx][4] == "S" 	 
		SA1->A1_VEND := IIf(Empty(SA1->A1_VEND),"S",SA1->A1_VEND)
	Else
		SA1->A1_VEND := IIf(Empty(SA1->A1_VEND),"N",SA1->A1_VEND)
	EndIf
	MsUnlock() 
	SA1->(dbSkip())
			
Next nx  

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSA12308 ³ Autor ³ Marcelo Custodio     ³ Data ³23/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campo A1_TIPO para excluir opcoes de importacao e ³±±
±±³          ³ exportacao no cadastro de pessoas                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSA12308()

dbselectarea("SA1")
SA1->(dbsetorder(1))
SA1->(dbGotop())

While !SA1->(Eof())

	If SA1->A1_TIPO $ "56"
	    Reclock ("SA1",.F.)	
		SA1->A1_TIPO = "7"
		MsUnlock() 
	EndIf
	SA1->(dbSkip())
EndDo

Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    UpdTB050907 ³ Autor ³ Rodrigo Aquino       ³ Data ³05/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ verifica todos as tabelas que possuem um codigo de CFOP 
±±³          ³ se estes codigo tiverem 3 digitos... eles serão substituidos
			   por um codigo 0000 - indicando ausencia de CFOP, pois de 
			   acordo com a ultima lei, não há mais códigos com 3 digitos.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdTB050907()

dbselectarea("SD1")
SD1->(dbGotop())
While SD1->(!Eof())
	If LEN(ALLTRIM(SD1->D1_CFOP)) == 3
		Reclock("SD1",.F.)
		SD1->D1_CFOP:="0000"
		Msunlock()
	Endif
	SD1->(dbSkip())
End


dbselectarea("SD2")
SD2->(dbGotop())
While SD2->(!Eof())
	If LEN(ALLTRIM(SD2->D2_CFOP)) == 3
		Reclock("SD2",.F.)
		SD2->D2_CFOP:="0000"
		Msunlock()
	Endif
	SD2->(dbSkip())
End


dbselectarea("SC6")
SC6->(dbGotop())
While SC6->(!Eof())
	If LEN(ALLTRIM(SC6->C6_CFOP)) == 3
		Reclock("SC6",.F.)
		SC6->C6_CFOP:="0000"
		Msunlock()
	Endif
	SC6->(dbSkip())
End
 

dbselectarea("SF4")
SF4->(dbGotop())
While SF4->(!Eof())
	If LEN(ALLTRIM(SF4->F4_CF)) == 3
		Reclock("SF4",.F.)
		SF4->F4_CF:="0000"
		Msunlock()
	Endif
	SF4->(dbSkip())
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    DltTB050907 ³ Autor ³ Rodrigo Aquino       ³ Data ³05/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ apaga todos os registros que possuem 3 digitos da tabela CFOP
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DltTB050907()
      
dbSelectArea("SFF")
SFF->(dbGotop())
//modificando o registro 000 que indica a ausencia de CFOP de "000" para "0000"
While SFF->(!Eof())
	If ALLTRIM(SFF->FF_COD) == "000"
		Reclock("SFF",.F.)
		SFF->FF_COD := "0000"
		MsUnlock() 
		exit
	Endif
	SFF->(dbSkip())
End

SFF->(dbGotop())
While SFF->(!Eof())
	If LEN(ALLTRIM(SFF->FF_COD)) == 3
		RecLock("SFF",.F.)
		dbDelete()
		MsUnlock()
	Endif
	SFF->(dbSkip())
End

Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o  UpdFilial1302 ³ Autor ³ Rodrigo Aquino       ³ Data ³13/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualizao do conteudo do campo filial, incluindo "  " ou a filial 
               corrente - caso seja exclusivo
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdFilial1302()
Local nCont := 0
Local nTotal := 0   

//Local aTabs := {"SA1","SA6","SED","SA2","SE1","SE2","SE3","SEP","SM2","SE5","SE9","SA7","SE8","SB1","SAH","SAG","SBM","SE6","SC0","SC1","SC7","SC8","SB2","SF1","SD1","SF4","SFF","SFC","SD3","SF5","SB9","SD2","SC5","SC6","SFB","SEK","SEL","SFG","SFH","SFE","SF2","SG1","SX6","SF7","SA8","SA9","SC2","ST3","SX1","SD4","SFI","SAA","SAB","SAC","SAD","SAE","SAF","SEB","SEC","SEE","SEF","SBX","SBZ","SEG","SEH","SEI","SEJ","SEM","SEN","SEO","SF3","SER"}
Local aTabs := smallBra(); //buscando todas as tabelas que estao geradas no smallbra - dessa forma, teremos certeza de que nao faltara nenhuma no momento da transicao da filial

Local cPrefCpo := ""

nTotal := Len( aTabs )

For nCont := 1 to nTotal
	
	If AliasInDic(aTabs[nCont,1]) 
	
		dbselectarea(aTabs[nCont,1]) 
		Set Index To
		(aTabs[nCont,1])->(dbGotop())
		
		If aTabs[nCont,1] == "SC7"
			While SC7->(!Eof())
				Reclock("SC7",.F.)
				SC7->C7_FILENT := IIf(Empty(SC7->C7_FILENT),xFilial("SC7"),SC7->C7_FILENT)
				SC7->C7_FILCOB := IIf(Empty(SC7->C7_FILCOB),xFilial("SC7"),SC7->C7_FILCOB)
				Msunlock()
				SC7->(dbSkip())
			End
		EndIf
		
		//formando o nome do campo
		cPrefCpo := substr(aTabs[nCont,1], 2, 2)+"_FILIAL"
		
		While (aTabs[nCont,1])->(!Eof())
			Reclock(aTabs[nCont,1],.F.)
			&(cPrefCpo) := xFilial(aTabs[nCont,1])
			Msunlock()
			(aTabs[nCont,1])->(dbSkip())
		EnddO
		
		dbselectarea(aTabs[nCont,1]) 
		dbCloseArea()
		ChkFile(aTabs[nCont,1])
		
	EndIf
	
next

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdTES2602ºAutor  ³Fluvio              º Data ³  02/26/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualizacao do campo INPISCO da tabela SF4                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function UpdTES2602()
	
dbselectarea("SF4") 
SF4->(dbGotop())
		
While SF4->(!Eof())
	Reclock("SF4",.F.)
	SF4->F4_INPISCO := IIf(Empty(SF4->F4_INPISCO),"2",SF4->F4_INPISCO)
	Msunlock()
	SF4->(dbSkip())
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSA1CredºAutor  ³Fluvio              º Data ³  02/27/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campos criados no arquivo SA1 para implementacao   º±±
±±º          ³do Limite de credito.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSA1Cred()
dbselectarea("SA1")
SA1->(dbGotop())

While SA1->(!Eof())
	
	Reclock("SA1",.F.)
	SA1->A1_LIMCRED := IIf(Empty(SA1->A1_LIMCRED),0,SA1->A1_LIMCRED)
	SA1->A1_CREDITO := IIf(Empty(SA1->A1_CREDITO),"N",SA1->A1_CREDITO)
	MsUnlock()
	SA1->(dbSkip())
EndDo
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSEFilO ºAutor  ³Jorge               º Data ³  02/27/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campos criados nos arquvos do financeiro           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSEFilO(aArqus)

Local nxI
Local cCpoFil

For nxI := 1 To Len(aArqus)
	dbSelectArea(aArqus[nxI])
	dbGoTop()
	cCpoFil := Substr(aArqus[nxI],2,2)+"_FILORIG"
	While !Eof()
		RecLock(aArqus[nxI],.F.)
		&(cCpoFil) := cFilAnt
		MsUnLock()
		dbSkip()
	EndDo
Next

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FDelSX1   ºAutor  ³Daniel Matos        º Data ³  01/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Deleta pergunta                                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FDelSX1(cGrupo)

Local aAreSX1 := {}

dbSelectArea("SX1")
aAreSX1:=GetArea()
dbSeek(cGrupo)
While(!Eof() .And. SX1->X1_GRUPO == cGrupo)
	Reclock("SX1",.F.)
	dbDelete()	
	MsUnlock()
	SX1->(dbSkip())
EndDo
RestArea(aAreSX1)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuAti   ºAutor  ³Daniel Matos        º Data ³  03/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campos (A1_ATIVO/B1_ATIVO)                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuAti()

Local aAreSA1 := {}
Local aAreSB1 := {}

dbSelectArea("SA1")
aAreSA1:=GetArea()
dbGoTop()
While(!Eof())
	Reclock("SA1",.F.)
	SA1->A1_ATIVO:="1"	
	MsUnlock()
	SA1->(dbSkip())
EndDo

dbSelectArea("SB1")
aAreSB1:=GetArea()
dbGoTop()
While(!Eof())
	Reclock("SB1",.F.)
	SB1->B1_ATIVO:="1"	
	MsUnlock()
	SB1->(dbSkip())
EndDo
RestArea(aAreSA1)
RestArea(aAreSB1)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FVerCadFilºAutor  ³Daniel Matos        º Data ³  03/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a estrutura do array aStrNew é igual a estruturaº±±
±±º          ³do CADFIL. Se for diferente cria nova estrutura.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³21/07/08  ³Rafael Almeida ³ Alterada a estrutura do array a ser        ³±±
±±³          ³               ³ retornado.								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FVerCadFil()

Local aStrNew:={}

aAdd(aStrNew,{"COD",'C',2,0})
aAdd(aStrNew,{"DESCRICAO",'C',9,0})
aAdd(aStrNew,{"EMPRESA",'C',80,0})
aAdd(aStrNew,{"PAIS",'C',18,0})
aAdd(aStrNew,{"ENDERECO",'C',80,0})
aAdd(aStrNew,{"CNPJ",'C',18,0})
aAdd(aStrNew,{"TELEFONE",'C',18,0})
aAdd(aStrNew,{"ACCESS",'C',1,0})
aAdd(aStrNew,{"CIDADE",'C',40,0})
aAdd(aStrNew,{"ESTADO",'C',2,0})
aAdd(aStrNew,{"BAIRRO",'C',30,0})
aAdd(aStrNew,{"CEP",'C',10,0})
aAdd(aStrNew,{"INSCR",'C',18,0})
aAdd(aStrNew,{"FAX",'C',15,0})
aAdd(aStrNew,{"MAIL",'C',35,0})
aAdd(aStrNew,{"FANTASIA",'C',80,0,"Nome Fantasia",{"Nome Fantasia",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''})
aAdd(aStrNew,{"TPINSC",'N',01,0,"Tipo IE",{"Tipo IE",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''}) 
aAdd(aStrNew,{"INSMUN",'C',18,0,"Inscr.Municipal",{"Inscr.Municipal",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''})                 
aAdd(aStrNew,{"CODMUN",'C',07,0,"Cod. Municipio",{"Cod. Municipio",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''})                 
aAdd(aStrNew,{"NIRE",'C',25,0,"NIRE",{"NIRE",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''})                 
aAdd(aStrNew,{"DTNIRE",'D',08,0,"Data NIRE",{"Data NIRE",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''})                         
aAdd(aStrNew,{"CNAE",'C',07,0,"CNAE",{"CNAE",'','','',''},'@!',.F.,.F.,'','',.F.,.F.,{},{},{},999,1,.F.,''})                 

FStrCadFil(aStrNew)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuSA8   ºAutor  ³Daniel Matos        º Data ³  04/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Insere Estado EX no SA8                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuSA8()

Local aAreSA8:={}

dbSelectArea("SA8")
aAreSA8:=GetArea()
dbSetOrder(1)
If !dbSeek(xFilial("SA8")+"EX")
	RecLock("SA8",.T.)
	Replace	A8_FILIAL With xFilial("SA8")
	Replace	A8_SIGLA  With "EX"
	Replace	A8_DESCRI With "EXTERIOR"
	MsUnlock()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAllTablesºAutor  ³Jorge               º Data ³  02/27/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna todas as tabelas do produto em um array             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FAllTables()

Local aTables := {}
Local aDicBra := SmallDic()
Local nxI                := 1

For nxI := 1 To Len(aDicBra)
	aadd(aTables,aDicBra[nxI,1])
Next      

Return(aTables)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuFre   ºAutor  ³Daniel Matos        º Data ³  16/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campo (FR4_FRETICM)                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuFre()

Local aAreSF4 := {}

dbSelectArea("SF4")
aAreSF4:=GetArea()
dbGoTop()
While(!Eof())
	Reclock("SF4",.F.)
	SF4->F4_FRETICM:="1"	
	MsUnlock()
	SF4->(dbSkip())
EndDo

RestArea(aAreSF4)

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuOriSC5ºAutor  ³Daniel Matos        º Data ³  23/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campo (C5_ORIGEM)                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuOriSC5()

Local aAreSC5 := {}

dbSelectArea("SC5")
aAreSC5:=GetArea()
dbGoTop()
While(!Eof())
	Reclock("SC5",.F.)
	SC5->C5_ORIGEM:="P"
	MsUnlock()
	SC5->(dbSkip())
EndDo

RestArea(aAreSC5)

Return Nil




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuLayFatºAutor  ³Daniel Matos        º Data ³  17/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Apenda campos no Layout de Impressao referentes a FATURA    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuLayFat()

Local aLayout := {}
Local cCod := ""
Local cLay := 0
Local nCol := 0
Local nColF := 0
Local nLin := 0
Local nLinF := 0
Local nPos := 0
Local nPosN := 0

dbSelectArea("SAD")
dbGoTop()
While (!Eof())

	aLayout := Car_Layout(SAD->AD_COD)
	nPos:=ASCAN(aLayout, {|aVal| Alltrim(aVal[LAYOUT_CAMPO]) == "FATURAS"})
	nPosN:=ASCAN(aLayout, {|aVal| Alltrim(aVal[LAYOUT_CAMPO]) == "FATURA_NUMERO"})
	
	If nPos > 0 .And. nPosN == 0
	
		cCod := SAD->AD_COD
		cLay := SAD->AD_TLAYOUT
		nLin := aLayout[nPos][LAYOUT_LINHA_INICIAL]
		nLinF := aLayout[nPos][LAYOUT_LINHA_FINAL]
		nCol := aLayout[nPos][LAYOUT_COLUNA_INICIAL]
		
		dbSelectArea("SAF")
		Reclock("SAF",.T.)
		SAF->AF_FILIAL  := xFilial("SAF")
		SAF->AF_LAYOUT  := cLay
		SAF->AF_TIPO    := "1"
		SAF->AF_CAMPO   := "FATURA_NUMERO"	
		SAF->AF_DESCCPO := "FATURA NUMERO"
		SAF->AF_ALIAS   := "SC5"
		SAF->AF_EXPRES  := '""'
		MsUnlock()
		
		Reclock("SAF",.T.)
		SAF->AF_FILIAL  := xFilial("SAF")
		SAF->AF_LAYOUT  := cLay
		SAF->AF_TIPO    := "1'
		SAF->AF_CAMPO   := "FATURA_DATA"	
		SAF->AF_DESCCPO := "FATURA DATA"
		SAF->AF_ALIAS   := "SC5"
		SAF->AF_EXPRES  := '""'
		MsUnlock()
		
		Reclock("SAF",.T.)
		SAF->AF_FILIAL  := xFilial("SAF")
		SAF->AF_LAYOUT  := cLay
		SAF->AF_TIPO    := "1'
		SAF->AF_CAMPO   := "FATURA_VALOR"	
		SAF->AF_DESCCPO := "FATURA VALOR"
		SAF->AF_ALIAS   := "SC5"
		SAF->AF_EXPRES  := "V225"
		SAF->AF_ORDEM   := "990"
		MsUnlock()
		
		dbSelectArea("SAE")
		Reclock("SAE",.T.)
		SAE->AE_FILIAL  := xFilial("SAE")
		SAE->AE_COD     := cCod
		SAE->AE_TIPO    := "1'
		SAE->AE_CAMPO   := "FATURA_NUMERO"	
		SAE->AE_DESCCPO := "FATURA NUMERO"
		SAE->AE_LINHA   := nLin
		SAE->AE_COLUNA  := nCol
		SAE->AE_LINFIM  := nLinF
		SAE->AE_COLFIM  := nCol+10
		SAE->AE_ALIAS   := "SC5"
		MsUnlock()	
	
		nCol+=15	
		dbSelectArea("SAE")
		Reclock("SAE",.T.)
		SAE->AE_FILIAL  := xFilial("SAE")
		SAE->AE_COD     := cCod
		SAE->AE_TIPO    := "1'
		SAE->AE_CAMPO   := "FATURA_DATA"	
		SAE->AE_DESCCPO := "FATURA DATA"
		SAE->AE_LINHA   := nLin
		SAE->AE_COLUNA  := nCol
		SAE->AE_LINFIM  := nLinF
		SAE->AE_COLFIM  := nCol+9
		SAE->AE_ALIAS   := "SC5"
		MsUnlock()
		
		nCol+=30	
		dbSelectArea("SAE")
		Reclock("SAE",.T.)
		SAE->AE_FILIAL  := xFilial("SAE")
		SAE->AE_COD     := cCod
		SAE->AE_TIPO    := "1'
		SAE->AE_CAMPO   := "FATURA_VALOR"	
		SAE->AE_DESCCPO := "FATURA VALOR"
		SAE->AE_LINHA   := nLin
		SAE->AE_COLUNA  := nCol
		SAE->AE_LINFIM  := nLinF
		SAE->AE_COLFIM  := nCol+15
		SAE->AE_ALIAS   := "SC5"
		SAE->AE_ORDEM   := "990"	
		MsUnlock()			
		
	EndIf

	dbSelectArea("SAD")
	dbSkip()
EndDo

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuSAG  ºAutor  ³Adalton Martins Gomesº Data ³  16/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Insere registro de controle de qualidade "CQ" em SAG        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuSAG()
Local _aarea:=GetArea()			

DBselectArea("SAG")
RecLock("SAG", !dbseek(xFilial("SAG")+"CQ"))
SAG->AG_FILIAL:=xFilial("SAG")
SAG->AG_LOCAL:="CQ"
SAG->AG_DESCRI:=STR0031 //"CONTROLE DE QUALIDADE"
MsUnLock()			
RestArea(_aarea)
Return Nil



Static Function FRetSF4()

dbSelectArea("SF4")
dbGoTop()
While (!Eof())

	Reclock("SF4",.F.)
	SF4->F4_RETPIS := "2"
	SF4->F4_RETCOF := "2"
	MsUnlock()

	SF4->(dbSkip())
EndDo

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAltSF3SFZºAutor  ³Daniel Matos        º Data ³  30/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alteração de SF3 para SF8                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAltSF3SFZ

Local cQuery := ""
Local cNewArq := ""
Local cRootPath := GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")
Local cStartPath := GetPvProfString(GetEnvServer(),"StartPath","","totvsappserver.ini")
Local aStruSF3 := {}

If AliasInDic("SF3")
//	dbSelectArea("SF3")                                                                         
	aStruSF3 := SF3->(dbStruct())
	//Estrutura do SF3 qdo era a table de substituição tributária
	If Len(aStruSF3) == 7
	
		Select("SFZ")
		
		#IFDEF TOP
		
			Begin Transaction 
				cQuery  := "SELECT F3_FILIAL, "
				cQuery  += "	   F3_CODPROD, "
				cQuery  += "	   F3_DESCRI, "
				cQuery  += "	   F3_EST, "
				cQuery  += "	   F3_TIPO, "
				cQuery  += "	   F3_VALOR, "
				cQuery  += "	   F3_ALIQUF, "
				cQuery  += "	   D_E_L_E_T_, "
				cQuery  += "	   R_E_C_N_O_ "
				cQuery  += "INTO #SF3TMP "
				cQuery  += "FROM SF3 "
				cQuery  += " "
				cQuery  += "INSERT INTO SFZ "
				cQuery  += "SELECT * FROM #SF3TMP "
				cQuery  += " "
				cQuery  += "DELETE SF3 "
																
				TCSqlExec(cQuery)
			End Transaction
								
		#ELSE
			If X31CopyFile(cRootPath+"DATA\"+"SF3.DTC",cRootPath+cStartPath+"SF3PARASFZ.DTC")
				
				cNewArq := 'SF3PARASFZ'
				dbUseArea(.T.,'CTREE',cNewArq,, .F., .F.)		
				dbSelectArea(cNewArq)
				
				Copy To &cNewArq Delimited
				
				dbSelectArea("SFZ")
				Append From &cNewArq Delimited
				
				If !TcDelfile("SF3")
					Ferase(cRootPath+"DATA\SF3"+GetDBExtension())
					Ferase(cRootPath+"DATA\SF3"+OrdBagExt())			
				EndIf		
				
			EndIf
		#ENDIF
			
	EndIf
EndIf

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FVerComparºAutor  ³Daniel Matos        º Data ³  30/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se compras está especifico e faturamento comp. e   º±±
±±º          ³vice versa.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FVerCompar

Local cAcsCom:=""
Local cAcsFat:=""

/*
"001","Financeiro"
"002","Compras"
"003","Estoque"
"004","Faturamento"
*/

If ( Select("FILINFO") > 0 )
	  	
	dbSelectArea("FILINFO")
	dbSetOrder(1)
	dbSeek("002")
	If !Eof()
		cAcsCom:=FILINFO->ACCESS
	EndIf
	
	dbSelectArea("FILINFO")
	dbSetOrder(1)
	dbSeek("004")
	If !Eof()
		cAcsFat:=FILINFO->ACCESS
	EndIf
	
	Do Case
		Case cAcsCom=="N" .And. cAcsFat=="S"
			dbSelectArea("FILINFO")
			dbSetOrder(1)   
			dbSeek("004")
			Reclock("FILINFO",.F.)
			Replace ACCESS With "N"			
			MsUnlock()			
			Aviso("ATENCAO","O módulo de FATURAMENTO não terá o tipo de acesso centralizado!",{'Ok'})
		Case cAcsCom=="S" .And. cAcsFat=="N"
			dbSelectArea("FILINFO")
			dbSetOrder(1)   
			dbSeek("002")
			Reclock("FILINFO",.F.)
			Replace ACCESS With "N"
			MsUnlock()
			Aviso("ATENCAO","O módulo de COMPRAS não terá o tipo de acesso centralizado!",{'Ok'})
	EndCase
EndIf

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuLvrTesºAutor  ³Daniel Matos        º Data ³  30/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campos na TES do Livro Fiscal                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuLvrTes

dbSelectArea("SF4")
dbGoTop()

While ( !Eof() ) 

	Reclock("SF4",.F.)
	Replace F4_LFICM With "1"
	Replace F4_LFIPI With "1"
	MsUnlock()

	SF4->(dbSkip())
EndDo

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuSF4  ºAutor  ³Rafael Almeida				³  20/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza os campos F4_PODER3, F4_CSTPIS, F4_CSTCOF          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                   
Static Function FAtuSF4()

Local aAreaOld := GetArea()

dbSelectArea("SF4")
dbSetOrder(1)

While SF4->(!Eof())   

	RecLock("SF4",.F.)
	If Empty(SF4->F4_PODER3)
		SF4->F4_PODER3 := "N"
	EndIf           
	
	If Empty(SF4->F4_CSTPIS) .And. SF4->F4_PISCOF $ "1/3" 
		SF4->F4_CSTPIS := "01"
	EndIf     

	If Empty(SF4->F4_CSTCOF) .And. SF4->F4_PISCOF $ "2/3" 
		SF4->F4_CSTCOF := "01"
	EndIf     

	SF4->(MsUnlock())
	SF4->(dbSkip())
EndDo

RestArea(aAreaOld)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuSAG  ºAutor  ³Adalton Martins Gomesº Data ³  16/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Insere registro de controle de qualidade "CQ" em SAG        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuSAG()
Local _aarea:=GetArea()			

DBselectArea("SAG")
RecLock("SAG", !dbseek(xFilial("SAG")+"CQ"))
SAG->AG_FILIAL:=xFilial("SAG")
SAG->AG_LOCAL:="CQ"
SAG->AG_DESCRI:=STR0031 //"CONTROLE DE QUALIDADE"
MsUnLock()			
DBselectArea("SB1")
dbsetorder(1)
dbgotop()
while !eof()
  if ALLTRIM(SB1->B1_CQ)==""
	RecLock("SB1", .F.)
	SB1->B1_CQ:="2" //NÃO CONTROLA
	MsUnLock()			  
  endif
  dbskip()
enddo
RestArea(_aarea)
Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuRateioºAutor  ³Daniel Matos        º Data ³  01/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Deleta resgitros de rateio no SDE se nao existir o título. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FAtuRateio()

dbSelectArea("SDE")
dbGoTop()
While ( SDE->(!EoF()) )
    
	//Contas a Pagar
	If AllTrim(SDE->DE_Origem) == "SM1M020"
		dbSelectArea("SE2")
		dbSetOrder(1) //E2_FILIAL, E2_NUM, E2_PARCELA, E2_TIPO, E2_PESSOA, E2_SERIE, R_E_C_N_O_, D_E_L_E_T_
		If !dbSeek(xFilial("SE2")+SDE->DE_Doc+SDE->DE_ParcIte+SDE->DE_Tipo+SDE->DE_Pessoa+SDE->DE_Serie)
			dbSelectArea("SDE")
			Reclock("SDE",.F.)
			dbDelete()
			MsUnlock()
		EndIf
	EndIf

	//Contas a Receber
	If AllTrim(SDE->DE_Origem) == "SM1M010"
		dbSelectArea("SE1")
		dbSetOrder(1)
		If !dbSeek(xFilial("SE1")+SDE->DE_Doc+SDE->DE_ParcIte+SDE->DE_Tipo+SDE->DE_Pessoa+SDE->DE_Serie)
			dbSelectArea("SDE")
			Reclock("SDE",.F.)
			dbDelete()
			MsUnlock()
		EndIf
	EndIf

	SDE->(dbSkip())
EndDo

Return ( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuSF4  ºAutor  ³Rafael Almeida				³  20/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza os campos B1_RASTRO                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                   
Static Function FAtuLote()

Local aAreaOld := GetArea()

dbSelectArea("SB1")
dbSetOrder(1)
dbGoTop()
While SB1->(!Eof())   
	If Empty(SB1->B1_RASTRO)
		RecLock("SB1",.F.)
		SB1->B1_RASTRO := "N"
		SB1->(MsUnlock())
	EndIf           

	SB1->(dbSkip())
EndDo

RestArea(aAreaOld)

Return Nil



Static Function FSA1020809()

SA1->(dbGoTop())
While SA1->( ! EoF() )

	Reclock("SA1",.F.)
	SA1->A1_TPCGC := IIf(!Empty(SA1->A1_CGC).And.Len(AllTrim(SA1->A1_CGC))==11,"F",Iif(!Empty(SA1->A1_CGC).And.Len(AllTrim(SA1->A1_CGC))==14,"J",""))
	MsUnlock()
		
	SA1->(dbSkip())
EndDo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FAtuMashupºAutor  ³Daniel A.M. Moreira           02/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza informações do Mashup TOTVS                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function FAtuMashup

Local cPesqA1 := xFilial("SXV")+"Correios.PesquisaCEP                    SA1"
Local cPesqA2 := xFilial("SXV")+"Correios.PesquisaCEP                    SA2"
Local cPesqA6 := xFilial("SXV")+"Correios.PesquisaCEP                    SA6"
Local cPesqRF := xFilial("SXV")+"ReceitaFederal.CPF_CNPJ                 SA1"
Local cMemoA1 := '<?xml version="1.0" encoding="UTF-8"?><Parameter><ParamIn><ORDEM>01</ORDEM><ORIGEM>1</ORIGEM><CAMPO>A1_CEP    </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>02</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Estado</PARAMETRO><TIPO>List</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>03</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>04</ORDEM><ORIGEM></ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID></ParamIn><ParamOut><ORDEM>01</ORDEM><CAMPO>A1_CEP    </CAMPO><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><ORDEM>02</ORDEM><CAMPO>A1_END    </CAMPO><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><ORDEM>03</ORDEM><CAMPO>A1_BAIRRO    </CAMPO><PARAMETRO>Bairro</PARAMETRO><TIPO>String</TIPO><ORDEM>04</ORDEM><CAMPO>A1_MUN    </CAMPO><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><ORDEM>05</ORDEM><CAMPO>A1_EST </CAMPO><PARAMETRO>Estado</PARAMETRO><TIPO>String</TIPO></ParamOut></Parameter>'
Local cMemoA2 := '<?xml version="1.0" encoding="UTF-8"?><Parameter><ParamIn><ORDEM>01</ORDEM><ORIGEM>1</ORIGEM><CAMPO>A2_CEP    </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>02</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Estado</PARAMETRO><TIPO>List</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>03</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>04</ORDEM><ORIGEM></ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID></ParamIn><ParamOut><ORDEM>01</ORDEM><CAMPO>A2_CEP    </CAMPO><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><ORDEM>02</ORDEM><CAMPO>A2_END    </CAMPO><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><ORDEM>03</ORDEM><CAMPO>A2_BAIRRO    </CAMPO><PARAMETRO>Bairro</PARAMETRO><TIPO>String</TIPO><ORDEM>04</ORDEM><CAMPO>A2_MUN    </CAMPO><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><ORDEM>05</ORDEM><CAMPO>A2_EST </CAMPO><PARAMETRO>Estado</PARAMETRO><TIPO>String</TIPO></ParamOut></Parameter>'
Local cMemoA6 := '<?xml version="1.0" encoding="UTF-8"?><Parameter><ParamIn><ORDEM>01</ORDEM><ORIGEM>1</ORIGEM><CAMPO>A6_CEP    </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>02</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Estado</PARAMETRO><TIPO>List</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>03</ORDEM><ORIGEM> </ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID><ORDEM>04</ORDEM><ORIGEM></ORIGEM><CAMPO>          </CAMPO><TIPOOBJ> </TIPOOBJ><COLUMN> </COLUMN><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><OBRIGAT>2</OBRIGAT><VALID>                                        </VALID></ParamIn><ParamOut><ORDEM>01</ORDEM><CAMPO>A6_CEP    </CAMPO><PARAMETRO>CEP</PARAMETRO><TIPO>String</TIPO><ORDEM>02</ORDEM><CAMPO>A6_END    </CAMPO><PARAMETRO>Endereco</PARAMETRO><TIPO>String</TIPO><ORDEM>03</ORDEM><CAMPO>A6_BAIRRO    </CAMPO><PARAMETRO>Bairro</PARAMETRO><TIPO>String</TIPO><ORDEM>04</ORDEM><CAMPO>A6_MUN    </CAMPO><PARAMETRO>Cidade</PARAMETRO><TIPO>String</TIPO><ORDEM>05</ORDEM><CAMPO>A6_EST </CAMPO><PARAMETRO>Estado</PARAMETRO><TIPO>String</TIPO></ParamOut></Parameter>'

SXV->(dbSetOrder(1))
If SXV->(dbSeek(cPesqA1))
	RecLock("SXV",.F.)
	SXV->XV_Mashup := "SOACEPService"
	SXV->XV_Type   := "SOACustomService"
	SXV->XV_Memo   := cMemoA1
	MsUnlock()
EndIf

If SXV->(dbSeek(cPesqA2))
	RecLock("SXV",.F.)
	SXV->XV_Mashup := "SOACEPService"
	SXV->XV_Type   := "SOACustomService"
	SXV->XV_Memo   := cMemoA2
	MsUnLock()	
EndIf

If SXV->(dbSeek(cPesqA6))
	RecLock("SXV",.F.)
	SXV->XV_Mashup := "SOACEPService"
	SXV->XV_Type   := "SOACustomService"
	SXV->XV_Memo   := cMemoA6
	MsUnLock()	
EndIf

If SXV->(dbSeek(cPesqRF))
	RecLock("SXV",.F.)
	SXV->XV_Type   := "SOAMashupStudioService"
	MsUnLock()
EndIf

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GIniRefRatºAutor  ³Daniel A.M. Moreira           02/06/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³RefreshRate no INI do server (sobe serviço do WF)           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function GIniRefRat

If "WFONSTART" $ GetPvProfString("ONSTART","JOBS","",GetSrvIni())
                DeleteKeyIni( "ONSTART", "REFRESHRATE",GetSrvIni())
                WritePProString ("ONSTART", "REFRESHRATE", "180",GetSrvIni())
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FSEAcomSC5ºAutor  ³Daniel A.M. Moreira           06/16/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ao excluir um PDV deve ser excluído também a tabela SEA.   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FSEAcomSC5

SEA->(dbGotop())
While (! SEA->(EoF()))
	SC5->(dbSetOrder(1))
	If !SC5->(dbSeek(xFilial("SC5")+SEA->EA_Num))
		Reclock("SEA",.F.)
		dbDelete()
		MsUnlock()
	EndIf
    SEA->(dbSkip())
EndDo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FSDEcomSF2ºAutor  ³Fluvio                        06/19/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ao excluir um NF de Saida deve ser excluído também a       º±±
±±º          ³ tabela SDE.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMCHKVER                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FSDEcomSF2

SDE->(dbGotop())
While (! SDE->(EoF()))
	SF2->(dbSetOrder(1))
	If !SF2->(dbSeek(xFilial("SF2")+SDE->DE_DOC))
		Reclock("SDE",.F.)
		dbDelete()
		MsUnlock()
	EndIf
    SDE->(dbSkip())
EndDo

Return Nil