#Include "DACONMS.CH"
#Include "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณDACONMS  ณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.2009ณฑฑ                                                 
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณPreparacao do meio-magnetico para a DACONMS                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณNenhum                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณNenhum                                                      ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function DACONMS(aMes,nVAgrDes,aWizCum,aCumVlrs,aWizNCum,aNCumVlr,aMercado,cFilArq,aFilsCalc)
Local lContinua	:= .F.
Local aWizard	:= MontPainel (@lContinua)
Local cTxt      :=""
Local cTxtBkp   :=""
Local cDir      :=""
Local cMsg      :=""
Local nOpcao    :=0
Local nLastKey  :=0
Local nHandle   :=0
Local nTotReg   :=3 //Inicia com 3 referentes aos 3 primeiros registros R01/R02/R03   
 
//Utilizados para gera็ใo das fichas 15A/25A e 15B/25B - RESUMO PIS/Pasep
Local n09A_15   :=0
Local n10A_15   :=0 
Local n09A_25   :=0  
Local n10A_25   :=0 
          
Private lEnd	:=.F.
Private lPisFol := ExistBlock("MTR971F")
Private lPisFolSN := Existblock("MTR971S")    

Default aMercado  := {{0,0,0},{0,0,0},{0,0,0}}

	//
	If !lContinua
		Return ({})
	EndIf


    //Cria Arquivo txt
    cDir    :=  AllTrim(aWizard[1][4])
	cTxt	:=	cDir+AllTrim(aWizard[1][5])+".IMP"
	
	If !(File (cTxt))
		nHandle	:=	MsFCreate (cTxt)
	Else
		cTxtBkp	:=	StrTran	(cTxt,	".IMP",	".#IM")
	
		cMsg	:=	STR0050+cTxt+STR0051						//"O arquivo "###" ja existe,"
		cMsg	+=	STR0052+cTxtBkp								//"o sistema gera um Backup "
		nOpcao	:=	Aviso ("Drive", cMsg, {STR0053,STR0054}) 	//"Abandonar"###"Continuar"
	
		If (nOpcao==1) .Or. (nLastKey==27)
			lEnd	:=	.T.
			Return (lEnd)
		Else
			If File (cTxtBkp)
				FErase (cTxtBkp)
			Endif
			FRename (cTxt, cTxtBkp)
			nHandle	:=	MsFCreate (cTxt)
		Endif
	Endif
	

    //Monta Registros Iniciais (Header/R01/R02/R03)
	MREGIni(cFilArq,@nHandle,aWizard,@aMes,@nTotReg)
	

	If mv_par07 == 2//Se Imprime Ficha aliquotas diferenciadas monto a Ficha 04A - Cadastro de Produtos Sujeitos a Alํquotas Diferenciadas
		//Monta Registros Referentes a Ficha 04A
		MREG04A(@nHandle,@aMes,@nTotReg)
	EndIf
	
	If mv_par12 == 2//Se Imprime Ficha aliquotas por Unidade de Medida monto a Ficha 05A - Cadastro de Produtos Sujeitos a Alํquotas por Unidade de Medida
		//Monta Registros Referentes a Ficha 05A
		MREG05A(@nHandle,@aMes,@nTotReg)
	EndIf
	
	
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณREGIME NAO CUMULATIVO 							  	ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If mv_par06 ==2
	
		//Monta Registros Referentes a Ficha 06A
		MREG06A(@nHandle,@aMes,@nTotReg,@nVAgrDes,aMercado)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFicha 06B - Apura็ใo dos Cr้ditos de PIS/PASEP - Importa็ใo - Regime Nใo Cumulativo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par09 == 2
			//Monta Registros Referentes a Ficha 06B
			MREG06B(@nHandle,@aMes,@nTotReg)
		EndIf
		
		//Monta Registros Referentes a Ficha 07A
		MREG07A(@nHandle,@aMes,@nTotReg)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 09A - PIS/PASEP - Aliquotas Diferenciadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par07 == 2
			//Monta Registros Referentes a Ficha 09A
			MREG09A(@nHandle,@aMes,@nTotReg,@n09A_15,@n09A_25)
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 10A - PIS/PASEP - Aliquotas por Unidade de Medida ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par12 == 2
			//Monta Registros Referentes a Ficha 10A
			MREG10A(@nHandle,@aMes,@nTotReg,@n10A_15)
		    MREG20A(@nHandle,@aMes,@nTotReg,@n10A_25)
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 11 e 12 - PIS/PASEP - Controle do Diferimento     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par14 == 2 
			//Monta Registros Referentes a Ficha 11 e 12
	   		MREG11(@nHandle,aWizard,"PIS",@nTotReg)  
			MREG12(@nHandle,aWizard,"PIS",@nTotReg)		
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 15B - PIS/PASEP - RESUMO                          ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par13 == 2                  
			//Monta Registro Referente a Ficha 15B
			MREG15B(@nHandle,@aMes,@nTotReg,n09A_15,n10A_15,aWizNCum,aNCumVlr)
			MREG25B(@nHandle,@aMes,@nTotReg,n09A_25,n10A_25,aWizNCum,aNCumVlr)
		Endif
		
		//Monta Registros Referentes a Ficha 16A
		MREG16A(@nHandle,@aMes,@nTotReg,@nVAgrDes,aMercado)
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFicha 16B - Apura็ใo dos Cr้ditos da COFINS - Importa็ใo - Regime Nใo Cumulativo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par09 == 2
			//Monta Registros Referentes a Ficha 16B
			MREG16B(@nHandle,@aMes,@nTotReg)
		EndIf
		
		//Monta Registros Referentes a Ficha 17A
		MREG17A(@nHandle,@aMes,@nTotReg)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 19A - COFINS - Aliquotas Diferenciadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par07 == 2
			//Monta Registros Referentes a Ficha 19A
			MREG19A(@nHandle,@aMes,@nTotReg)
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 21 e 22 - COFINS - Controle do Diferimento     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par14 == 2 
			MREG11(@nHandle,aWizard,"COF",@nTotReg)  
			MREG12(@nHandle,aWizard,"COF",@nTotReg) 
		EndIf
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณREGIME CUMULATIVO 									ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ElseIf mv_par06 ==1
	
		//Monta Registros Referentes a Ficha 08A
		MREG08A(@nHandle,@aMes,@nTotReg)
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 09A - PIS/PASEP - Aliquotas Diferenciadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par07 == 2
			//Monta Registros Referentes a Ficha 09A
			MREG09A(@nHandle,@aMes,@nTotReg,@n09A_15,@n09A_25)
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 10A - PIS/PASEP - Aliquotas por Unidade de Medida ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par12 == 2
			//Monta Registros Referentes a Ficha 10A
			MREG10A(@nHandle,@aMes,@nTotReg,@n10A_15)
		    MREG20A(@nHandle,@aMes,@nTotReg,@n10A_25)
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 11 e 12 - PIS/PASEP - Controle do Diferimento     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par14 == 2 
			//Monta Registros Referentes a Ficha 11 e 12
	   		MREG11(@nHandle,aWizard,"PIS",@nTotReg) 
			MREG12(@nHandle,aWizard,"PIS",@nTotReg)		
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 15A e 25A - PIS/PASEP - RESUMO                    ณ   
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par13 == 2
			//Monta Registro Referente a Ficha 15A e 25A
			MREG15A(@nHandle,@aMes,@nTotReg,n09A_15,n10A_15,aWizCum,aCumVlrs)  
			MREG25A(@nHandle,@aMes,@nTotReg,n09A_25,n10A_25,aWizCum,aCumVlrs)
		Endif
		
	
		//Monta Registros Referentes a Ficha 18A
		MREG18A(@nHandle,@aMes,@nTotReg)
		
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 19A - COFINS - Aliquotas Diferenciadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par07 == 2
			//Monta Registros Referentes a Ficha 19A
			MREG19A(@nHandle,@aMes,@nTotReg)
		EndIf 
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 21 e 22 - COFINS - Controle do Diferimento     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par14 == 2 
			MREG11(@nHandle,aWizard,"COF",@nTotReg)  
			MREG12(@nHandle,aWizard,"COF",@nTotReg) 
		EndIf
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณREGIME CUMULATIVO E NAO CUMULATIVO - AMBOS 	ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Else	
	
		//Monta Registros Referentes a Ficha 06A
		MREG06A(@nHandle,@aMes,@nTotReg,@nVAgrDes,aMercado)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFicha 06B - Apura็ใo dos Cr้ditos de PIS/PASEP - Importa็ใo - Regime Nใo Cumulativo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par09 == 2
			//Monta Registros Referentes a Ficha 06B
			MREG06B(@nHandle,@aMes,@nTotReg)
		EndIf	
	
		//Monta Registros Referentes a Ficha 07B
		MREG07B(@nHandle,@aMes,@nTotReg)
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 09A - PIS/PASEP - Aliquotas Diferenciadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par07 == 2
			//Monta Registros Referentes a Ficha 09A
			MREG09A(@nHandle,@aMes,@nTotReg,@n09A_15,@n09A_25)
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 10A - PIS/PASEP - Aliquotas por Unidade de Medida ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par12 == 2
			//Monta Registros Referentes a Ficha 10A
			MREG10A(@nHandle,@aMes,@nTotReg,@n10A_15)
			MREG20A(@nHandle,@aMes,@nTotReg,@n10A_25)
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 11 e 12 - PIS/PASEP - Controle do Diferimento     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par14 == 2 
			//Monta Registros Referentes a Ficha 11 e 12
	   		MREG11(@nHandle,aWizard,"PIS",@nTotReg)  
			MREG12(@nHandle,aWizard,"PIS",@nTotReg)		
		EndIf
		
		//Monta Registros Referentes a Ficha 16A
		MREG16A(@nHandle,@aMes,@nTotReg,@nVAgrDes,aMercado)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 15B - PIS/PASEP - RESUMO                          ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par13 == 2    
			//Monta Registro Referente a Ficha 15B
			MREG15B(@nHandle,@aMes,@nTotReg,n09A_15,n10A_15,aWizNCum,aNCumVlr) 
			MREG25B(@nHandle,@aMes,@nTotReg,n09A_25,n10A_25,aWizNCum,aNCumVlr)
		Endif
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFicha 16B - Apura็ใo dos Cr้ditos da COFINS - Importa็ใo - Regime Nใo Cumulativo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par09 == 2
			//Monta Registros Referentes a Ficha 16B
			MREG16B(@nHandle,@aMes,@nTotReg)
		EndIf
	
	
		//Monta Registros Referentes a Ficha 17B
		MREG17B(@nHandle,@aMes,@nTotReg)
	
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 19A - COFINS - Aliquotas Diferenciadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par07 == 2
			//Monta Registros Referentes a Ficha 19A
			MREG19A(@nHandle,@aMes,@nTotReg)
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณImprime Ficha 21 e 22 - COFINS - Controle do Diferimento     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par14 == 2 
			MREG11(@nHandle,aWizard,"COF",@nTotReg)  
			MREG12(@nHandle,aWizard,"COF",@nTotReg) 
		EndIf
	
	EndIf
	
	
	//Monta Registros Referentes a Ficha 30
	MREG30(@nHandle,aWizard,@nTotReg,aFilsCalc)
	
	//Monta o Fim do Arquivo
	MREGFim(@nHandle,nTotReg)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Fecha arquivo texto                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   
If (nHandle>=0)
	FClose (nHandle)
Endif
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMontPainelณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณPreparacao do wizard para auxilio das informacoes necessa-  ณฑฑ
ฑฑณ          ณ rias na composicao do meio-magnetico.                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณaWizard -> Array contendo as informacoes do wizard.         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณNenhum                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MontPainel (lContinua)
	Local	aPInicial	:=	{}
	Local	aPCfp		:=	{}
	Local	aWizard		:=	{}
	Local	cXNumEmp	:=	AllTrim(cEmpAnt+cFilAnt)
	//
	aWizard		:=	{}
	//
	//Painel Principal
	aAdd (aPInicial, STR0001)
	aAdd (aPInicial, "")
	aAdd (aPInicial, STR0002)
	aAdd (aPInicial, STR0003)
	//
	//Painel do Registro Tipo Header.
	aAdd (aPCfp, {})
	aAdd (aPCfp[1], STR0001)
	aAdd (aPCfp[1], STR0004)
	aAdd (aPCfp[1], {})
	aAdd (aPCfp[1][3], {0, "",,,,,,})
	aAdd (aPCfp[1][3], {0, "",,,,,,})
	aAdd (aPCfp[1][3], {1, STR0005,,,,,,})
	aAdd (aPCfp[1][3], {1, STR0006,,,,,,})
	aAdd (aPCfp[1][3], {2, ,"XXXX",1,,,,4})//Ano de Compet๊ncia
	aAdd (aPCfp[1][3], {3,,,,,{"0-Original","1-Retificador"},,})//Tipo de demonstrativo
	aAdd (aPCfp[1][3], {0, "",,,,,,})
	aAdd (aPCfp[1][3], {0, "",,,,,,})
	aAdd (aPCfp[1][3], {1, STR0007,,,,,,})
	aAdd (aPCfp[1][3], {1, STR0055,,,,,,})
	aAdd (aPCfp[1][3], {2, ,"XXX",1,,,,3})//Versao do Programa
	aAdd (aPCfp[1][3], {2, ,"XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",1,,,,40})//"Diretorio de destino"
	aAdd (aPCfp[1][3], {0, "",,,,,,})
	aAdd (aPCfp[1][3], {0, "",,,,,,})
	aAdd (aPCfp[1][3], {1, STR0056,,,,,,})
	aAdd (aPCfp[1][3], {0, "",,,,,,})
	aAdd (aPCfp[1][3], {2, ,"XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",1,,,,40})//"Nome do Arquivo"
	aAdd (aPCfp[1][3], {0, "",,,,,,})
	//
	//Painel para o Registro Dados Iniciais.
	aAdd (aPCfp, {})
	aAdd (aPCfp[2], STR0001)
	aAdd (aPCfp[2], STR0008)
	aAdd (aPCfp[2], {})
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {1, STR0009,,,,,,})
	aAdd (aPCfp[2][3], {1, STR0010,,,,,,})
	aAdd (aPCfp[2][3], {3,,,,,{"1-Mensal","2-Semestral"},,})//Periodicidade
	aAdd (aPCfp[2][3], {2, ,"XXXXXX", 1,0,,,6})//Ano/M๊s de Compet๊ncia
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {1, STR0011,,,,,,})
	aAdd (aPCfp[2][3], {1, STR0012,,,,,,})
	aAdd (aPCfp[2][3], {3,,,,,{"00-Nใo se Aplica","01-Extin็ใo","02-Fusใo","03-Incorpora็ใo/Incorporada","04-Incorpora็ใo/Incorporadora","05-Cisใo Total","06-Cisใo Parcial"},,})//Situacao Especial
	aAdd (aPCfp[2][3], {2, ,"XXXXXXXX", 3,,,,8})//Data do Evento
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {1, STR0013,,,,,,})
	aAdd (aPCfp[2][3], {1, STR0014,,,,,,})
	aAdd (aPCfp[2][3], {3,,,,,{"0-Nใo se aplica","1-Sim","2-Nใo"},,})//Desenquadramento
	aAdd (aPCfp[2][3], {2, ,"XXXXXXXX", 3,,,,8})//Data do Desenquadramento
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {1, STR0015,,,,,,})
	aAdd (aPCfp[2][3], {1, STR0016,,,,,,})
	aAdd (aPCfp[2][3], {3,,,,,{"01-PJ em Geral","02-Corretora Aut๔noma de Seguros","03-PJ Componente do Sist. Financ.","04-Soc. Segur. de Cap./Entde Aberta de Prev. Comp.","05-Imune do IRPJ","06-Isenta do IRPJ"},,})//Qualificacao para PJ
	aAdd (aPCfp[2][3], {3,,,,,{"00-Nใo se Aplica","01-Assist๊ncia Social","02-Educacional","03-Sindicato de Trabalhadores","04-Outras","05-Associa็ใo Civil","06-Cultural","07-Entidade Aberta de Previd๊ncia Comp. (Sem Fins Lucrativos)","08-Entidade Fechada de Prev. Comp.","09-Filantr๓pica","10-Sindicato","11-Recreativa","12-Cientํfica","13-Associa็ใo de Poupan็a e Empr้stimo"},,})//Tipo Entidade
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {1, STR0017,,,,,,})
	aAdd (aPCfp[2][3], {1, STR0018,,,,,,})
	aAdd (aPCfp[2][3], {3,,,,,{"0-Nใo se aplica","1-Sim","2-Nใo"},,})//Inclusใo Simples
	aAdd (aPCfp[2][3], {2, ,"XXXXXXXX", 3,,,,8})//Data da Inclusใo
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {1, STR0019,,,,,,})
	aAdd (aPCfp[2][3], {1, STR0020,,,,,,})
	aAdd (aPCfp[2][3], {3,,,,,{"0-Nใo se aplica","1-Regime Nใo Cumulativo","2-Regime Nใo Cumulativo e Cumulativo","3-Regime Cumulativo"},,})//Regime de Apur. PIS/PASEP e Cofins
	aAdd (aPCfp[2][3], {3,,,,,{"0-Nใo se aplica","1-Incidente","2-Nใo Incidente"},,})//Apur. Cr้ditos sobre Opera็๕es de Importa็ใo
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {1, STR0021,,,,,,})
	aAdd (aPCfp[2][3], {1, STR0022,,,,,,})	
	aAdd (aPCfp[2][3], {3,,,,,{"0-Nใo se aplica","1-Incidente","2-Nใo Incidente"},,})//Apur. Pis/Pasep e Cofins a aliquotas diferenciadas na Condicao de contribuinte
	aAdd (aPCfp[2][3], {3,,,,,{"0-Nใo se aplica","1-Incidente","2-Nใo Incidente"},,})//Apur. Pis/Pasep e Cofins a aliquotas diferenciadas na Condicao de Subst. Trib.
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {1, STR0023,,,,,,})
	aAdd (aPCfp[2][3], {1, STR0024,,,,,,})	
	aAdd (aPCfp[2][3], {3,,,,,{"0-Nใo se aplica","1-Incidente","2-Nใo Incidente"},,})//Apur. Pis/Pasep e Cofins a aliquotas por Unidade de Medida na Condicao de Contribuinte
	aAdd (aPCfp[2][3], {3,,,,,{"0-Nใo se aplica","1-Incidente","2-Nใo Incidente"},,})//Apur. Pis/Pasep e Cofins a aliquotas por Unidade de Medida na Condicao de Subst. Trib.
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {1, STR0025,,,,,,})
	aAdd (aPCfp[2][3], {1, STR0026,,,,,,})	
	aAdd (aPCfp[2][3], {3,,,,,{"1-Incidente","2-Nใo Incidente"},,})//Adicao de Contrib. ou Cr้dito Diferidos em Meses Anteriores
	aAdd (aPCfp[2][3], {3,,,,,{"1-Incidente","2-Nใo Incidente"},,})//Diferimento de Contrib. ou Cr้dito no M๊s
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {0, "",,,,,,})	
	aAdd (aPCfp[2][3], {1, STR0027,,,,,,})
	aAdd (aPCfp[2][3], {1, STR0028,,,,,,})	
	aAdd (aPCfp[2][3], {3,,,,,{"1-Incidente","2-Nใo Incidente"},,})//Cr้ditos Transferidos de Sucedidas no M๊s
	aAdd (aPCfp[2][3], {3,,,,,{"1-Incidente","2-Nใo Incidente"},,})//Contrib. e Cr้ditos Diferidos Transferidos de Sucedidas no M๊s
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {1, STR0029,,,,,,})
	aAdd (aPCfp[2][3], {1, STR0030,,,,,,})	
	aAdd (aPCfp[2][3], {3,,,,,{"1-Incidente","2-Nใo Incidente"},,})//Desconto no M๊s de Cr้ditos Transferidos por PJ Sucedidas
	aAdd (aPCfp[2][3], {3,,,,,{"0-Nใo Marcado","1-Vinc. เ Receita Auferida Exclusiv. no Merc. Interno","2-Vinc. เ Receita Auf. no Merc. Int. e de Export. Com base na Propor็ใo dos Custos Diretamente Apropriados","3-Vinc. เ Receita Auf. no Merc. Int. e de Export. Com base na Propor็ใo da Receita Bruta Auf."},,})//M้todo de Determina็ใo dos Cr้ditos
	aAdd (aPCfp[2][3], {0, "",,,,,,})
	aAdd (aPCfp[2][3], {0, "",,,,,,}) 
	aAdd (aPCfp[2][3], {1, STR0069,,,,,,})//Codigos de tipos de creditos
	aAdd (aPCfp[2][3], {0, "",,,,,,}) 	
	aAdd (aPCfp[2][3], {3,,,,,{"1-Vinc. เ Receita Trib. no Merc. Interno","2-Presumido - Atividades Agroindustriais","3-Vinc. a Embalagens para Revenda","4-Importa็ใo","5-Cumulativo"},,})//Codigos de tipos de creditos
	//
	//Painel do Registro Tipo R03 - Dados do Representante e do Responsแvel
	aAdd (aPCfp, {})
	aAdd (aPCfp[3], STR0007)
	aAdd (aPCfp[3], STR0031)
	aAdd (aPCfp[3], {})
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {1, STR0032,,,,,,})
	aAdd (aPCfp[3][3], {1, STR0033,,,,,,})
	aAdd (aPCfp[3][3], {2, ,"XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX", 1,0,,,150})//Nome Representante
	aAdd (aPCfp[3][3], {2, ,"XXXXXXXXXXX", 1,0,,,11})//CPF
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {1, STR0034,,,,,,})
	aAdd (aPCfp[3][3], {1, STR0035,,,,,,})
	aAdd (aPCfp[3][3], {2, ,"XXXX", 1,0,,,4})//DDD
	aAdd (aPCfp[3][3], {2, ,"XXXXXXXXX", 1,0,,,9})//Telefone
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {1, STR0036,,,,,,})
	aAdd (aPCfp[3][3], {1, STR0037,,,,,,})
	aAdd (aPCfp[3][3], {2, ,"XXXXX", 1,0,,,5})//Ramal
	aAdd (aPCfp[3][3], {2, ,"XXXX", 1,0,,,4})//DDD
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {1, STR0038,,,,,,})
	aAdd (aPCfp[3][3], {1, STR0039,,,,,,})
	aAdd (aPCfp[3][3], {2, ,"XXXXXXXXX", 1,0,,,9})//Fax
	aAdd (aPCfp[3][3], {2, ,"XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX", 1,0,,,115})//Email
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {1, STR0040,,,,,,})
	aAdd (aPCfp[3][3], {1, STR0041,,,,,,})
	aAdd (aPCfp[3][3], {2, ,"XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX", 1,0,,,150})//Nome do Responsavel
	aAdd (aPCfp[3][3], {2, ,"XXXXXXXXXXX", 1,0,,,11})//CPF Responsavel
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {1, STR0042,,,,,,})
	aAdd (aPCfp[3][3], {1, STR0043,,,,,,})
	aAdd (aPCfp[3][3], {2, ,"XXXXXXXXXXXXXXX", 1,0,,,15})//CRC Responsavel
	aAdd (aPCfp[3][3], {2, ,"XX", 1,0,,,2})//UF
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {1, STR0044,,,,,,})
	aAdd (aPCfp[3][3], {1, STR0045,,,,,,})
	aAdd (aPCfp[3][3], {2, ,"XXXX", 1,0,,,4})//DDD
	aAdd (aPCfp[3][3], {2, ,"XXXXXXXXX", 1,0,,,9})//Telefone Responsavel
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {1, STR0046,,,,,,})
	aAdd (aPCfp[3][3], {1, STR0047,,,,,,})
	aAdd (aPCfp[3][3], {2, ,"XXXXX", 1,0,,,5})//Ramal Responsavel
	aAdd (aPCfp[3][3], {2, ,"XXXX", 1,0,,,4})//DDD
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {0, "",,,,,,})
	aAdd (aPCfp[3][3], {1, STR0048,,,,,,})
	aAdd (aPCfp[3][3], {1, STR0049,,,,,,})
	aAdd (aPCfp[3][3], {2, ,"XXXXXXXXX", 1,0,,,9})//FAX Responsavel
	aAdd (aPCfp[3][3], {2, ,"XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX", 1,0,,,150})//Email Responsavel	
	
	
	//Painel do Registro Tipo 30 - Demonstrativo do PIS/Pasep e da Cofins Retidos na Fonte
	aAdd (aPCfp, {})
	aAdd (aPCfp[4], STR0007)
	aAdd (aPCfp[4], STR0057)
	aAdd (aPCfp[4], {})
	aAdd (aPCfp[4][3], {0, "",,,,,,})
	aAdd (aPCfp[4][3], {0, "",,,,,,})
	aAdd (aPCfp[4][3], {1, STR0058,,,,,,})
	aAdd (aPCfp[4][3], {1, STR0059,,,,,,})
	aAdd (aPCfp[4][3], {2, ,"XXXXXX", 1,,,,6})//Cliente De:
	aAdd (aPCfp[4][3], {2, ,"XXXXXX", 1,,,,6})//Cliente Ate:
	aAdd (aPCfp[4][3], {0, "",,,,,,})
	aAdd (aPCfp[4][3], {0, "",,,,,,})
	aAdd (aPCfp[4][3], {1, STR0060,,,,,,})
	aAdd (aPCfp[4][3], {1, STR0061,,,,,,})
	aAdd (aPCfp[4][3], {2, ,"XX", 1,,,,2})//Loja De:
	aAdd (aPCfp[4][3], {2, ,"XX", 1,,,,2})//Loja Ate:
	aAdd (aPCfp[4][3], {0, "",,,,,,})
	aAdd (aPCfp[4][3], {0, "",,,,,,})
	aAdd (aPCfp[4][3], {1, STR0062,,,,,,})
	aAdd (aPCfp[4][3], {1, STR0063,,,,,,})
	aAdd (aPCfp[4][3], {2, ,"XXXXXXXX", 3,,,,8})//Data Emissใo De:
	aAdd (aPCfp[4][3], {2, ,"XXXXXXXX", 3,,,,8})//Data Emissใo Ate:
	aAdd (aPCfp[4][3], {0, "",,,,,,})
	aAdd (aPCfp[4][3], {0, "",,,,,,})
	aAdd (aPCfp[4][3], {1, STR0064,,,,,,})
	aAdd (aPCfp[4][3], {1, STR0065,,,,,,})
	aAdd (aPCfp[4][3], {2, ,"XXXXXXXX", 3,,,,8})//Data Baixa. De:
	aAdd (aPCfp[4][3], {2, ,"XXXXXXXX", 3,,,,8})//Data Baixa. Ate:
	
	
	//
	lContinua	:=	xMagWizard (aPInicial, aPCfp, "DACONMS"+cXNumEmp)
	If (lContinua)
		lContinua	:=	xMagLeWiz ("DACONMS"+cXNumEmp, @aWizard, .T.)
	EndIf

Return (aWizard)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREGIniณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.2009 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros iniciais do arquivo magn้ticoบฑฑ
ฑฑบ          ณHeader/R01/R02/R03                       					 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaWizard -> Array contendo as configura็๕es da Wizard       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREGIni(@aWizard)                                          บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREGIni(cFilArq,nHandle,aWizard,aMes)
Local cRegistro   := ""
Local aAreaSM0 	  := SM0->(GetArea())

SM0->(MsSeek(cEmpAnt+cFilArq,.T.))

//Header
cRegistro := DACONFil ("DACONMS", 8)
cRegistro += DACONFil ("0000", 4)//Reservado
cRegistro += DACONFil (SubStr(aWizard[1][1],1,4),4) //Ano de Compet๊ncia
cRegistro += DACONFil ("0000", 4)//Reservado
cRegistro += DACONFil (Iif("1"$AllTrim(aWizard[1][2]),"1","0"),1)//Tipo de demonstrativo
cRegistro += DACONFil (SubStr(SM0->M0_CGC,1,14),14)//NI - CNPJ do Declarante
cRegistro += DACONFil ("2",1)//Tipo de NI
cRegistro += DACONFil (SubStr(aWizard[1][3],1,3),3) //Versao do Programa
cRegistro += DACONFil (SubStr(SM0->M0_NOMECOM,1,60),60) //Nome Empresarial
cRegistro += DACONFil (SubStr(SM0->M0_ESTENT,1,2),2) //UF domicilio do contribuinte
cRegistro += DACONFil ("0000000000", 10)//Reservado
cRegistro += DACONFil (Space (250), 250)//Reservado
cRegistro += DACONFil ("000", 3)//Reservado
cRegistro += DACONFil ("0000000000", 10)//Reservado

DACONGrava(cRegistro,nHandle)

//Dados Iniciais
cRegistro := DACONFil ("R01", 4)
cRegistro += DACONFil (SubStr(SM0->M0_CGC,1,14),14)//CNPJ
cRegistro += DACONFil (Iif("1"$AllTrim(aWizard[2][1]),"1","2"),1)//Periodicidade
cRegistro += DACONFil (SubStr(aWizard[2][2],1,6),6) //Ano/M๊s de Compet๊ncia
cRegistro += DACONFil (StrZero(Year(mv_par01),4)+StrZero(Month(mv_par01),2)+StrZero(Day(mv_par01),2),8) //Inicio do Periodo
cRegistro += DACONFil (StrZero(Year(mv_par02),4)+StrZero(Month(mv_par02),2)+StrZero(Day(mv_par02),2),8) //Inicio do Periodo
cRegistro += DACONFil (Iif("1"$AllTrim(aWizard[1][2]),"1","0"),1)//Tipo de demonstrativo
cRegistro += DACONFil (SubStr(aWizard[2][3],1,2),2)//Situacao Especial
cRegistro += DACONFil (Iif(SubStr(aWizard[2][3],1,2)$"00","00000000",SubStr(aWizard[2][4],1,8)),8)//Data do Evento
cRegistro += DACONFil (Iif(SubStr(aWizard[2][7],1,2)$"05/06",SubStr(aWizard[2][5],1,1),"0"),1)//Desenquadramento
cRegistro += DACONFil (Iif(SubStr(aWizard[2][5],1,1)$"0/2" .Or. SubStr(aWizard[2][7],1,2)$"05/06","00000000",SubStr(aWizard[2][6],1,8)),8)//Data do Desenquadramento
cRegistro += DACONFil ("0000000000", 10)//Filler
cRegistro += DACONFil (SubStr(aWizard[2][7],1,2),2)//Qualificacao para PJ
cRegistro += DACONFil (Iif(SubStr(aWizard[2][7],1,2)$"01/02/03/04","00",SubStr(aWizard[2][8],1,2)),2)//Tipo Entidade
cRegistro += DACONFil (Iif(SubStr(aWizard[2][7],1,2)$"05/06","0",SubStr(aWizard[2][9],1,1)),1)//Inclusใo Simples
cRegistro += DACONFil (Iif(SubStr(aWizard[2][9],1,1)$"0/2" .Or. SubStr(aWizard[2][7],1,2)$"05/06","00000000",SubStr(aWizard[2][10],1,8)),8)//Data da Inclusใo
cRegistro += DACONFil (Iif(SubStr(aWizard[2][7],1,2)$"02/03/04/05" .Or. (SubStr(aWizard[2][7],1,2)$"06" .And. SubStr(aWizard[2][8],1,2)$"07/08/13"),"0",SubStr(aWizard[2][11],1,1)),1)//Regime de Apur. PIS/PASEP e Cofins
cRegistro += DACONFil (Iif(SubStr(aWizard[2][7],1,2)$"02/03/04/05","0",SubStr(aWizard[2][12],1,1)),1)//Apur. Cr้ditos sobre Opera็๕es de Importa็ใo
cRegistro += DACONFil (Iif(SubStr(aWizard[2][7],1,2)$"02/03/04","0",SubStr(aWizard[2][13],1,1)),1)//Apur. Pis/Pasep e Cofins a aliquotas diferenciadas na Condicao de contribuinte
cRegistro += DACONFil (Iif(SubStr(aWizard[2][7],1,2)$"02/03/04","0",SubStr(aWizard[2][14],1,1)),1)//Apur. Pis/Pasep e Cofins a aliquotas diferenciadas na Condicao de Subst. Trib.
cRegistro += DACONFil (Iif(SubStr(aWizard[2][7],1,2)$"02/03/04","0",SubStr(aWizard[2][15],1,1)),1)//Apur. Pis/Pasep e Cofins a aliquotas por Unidade de Medida na Condicao de Contribuinte
cRegistro += DACONFil (Iif(SubStr(aWizard[2][7],1,2)$"02/03/04","0",SubStr(aWizard[2][16],1,1)),1)//Apur. Pis/Pasep e Cofins a aliquotas por Unidade de Medida na Condicao de Subst. Trib.
cRegistro += DACONFil (SubStr(aWizard[2][17],1,1),1)//Adicao de Contrib. ou Cr้dito Diferidos em Meses Anteriores
cRegistro += DACONFil (SubStr(aWizard[2][18],1,1),1)//Diferimento de Contrib. ou Cr้dito no M๊s
cRegistro += DACONFil (SubStr(aWizard[2][19],1,1),1)//Cr้ditos Transferidos de Sucedidas no M๊s
cRegistro += DACONFil (SubStr(aWizard[2][20],1,1),1)//Contrib. e Cr้ditos Diferidos Transferidos de Sucedidas no M๊s
cRegistro += DACONFil (SubStr(aWizard[2][21],1,1),1)//Desconto no M๊s de Cr้ditos Transferidos por PJ Sucedidas
cRegistro += DACONFil (Iif(SubStr(aWizard[2][22],1,1)$"0"," ",SubStr(aWizard[2][22],1,1)),1)//M้todo de Determina็ใo dos Cr้ditos
cRegistro += DACONFil ("0000000000", 10)//Filler

DACONGrava(cRegistro,nHandle)



//Dados Cadastrais
cRegistro := DACONFil ("R02", 4)//Tipo
cRegistro += DACONFil (SubStr(SM0->M0_CGC,1,14),14)//NI - CNPJ do Declarante
cRegistro += DACONFil (SubStr(SM0->M0_NOMECOM,1,150),150) //Nome Empresarial
cRegistro += DACONFil (SubStr(SM0->M0_NATJUR,1,4),4) //Natureza Juridica
cRegistro += DACONFil ("0000000", 7)//Filler
cRegistro += DACONFil (Substr(SM0->M0_ENDENT,1,Len(SM0->M0_ENDENT)-Len(Substr(SM0->M0_ENDENT,At(" ",SM0->M0_ENDENT),Len(SM0->M0_ENDENT)))),20) //Tipo Logradouro
cRegistro += DACONFil (SubStr(FisGetEnd (SM0->M0_ENDENT)[1],1,150),150) //Logradouro
cRegistro += DACONFil (SubStr(Num2Chr(FisGetEnd (SM0->M0_ENDENT)[2],6,0),1,6),6) //Numero
cRegistro += DACONFil (SubStr(FisGetEnd (SM0->M0_ENDENT)[4],1,50),50) //Complemento
cRegistro += DACONFil (SubStr(SM0->M0_BAIRENT,1,50),50) //Bairro
cRegistro += DACONFil (SubStr(SM0->M0_ESTENT,1,2),2) //UF
cRegistro += DACONFil (SubStr(SM0->M0_CIDENT,1,50),50) //MUNICIPIO
cRegistro += DACONFil (SubStr(StrTran(SM0->M0_CEPENT,"-",""),1,8),8) //CEP
cRegistro += DACONFil (Alltrim(Str(FisGetTel(SM0->M0_TEL)[2],4)),4)//DDD
cRegistro += DACONFil (AllTrim(Str(FisGetTel(SM0->M0_TEL)[3],15)),9) //Telefone
cRegistro += DACONFil (Alltrim(Str(FisGetTel(SM0->M0_FAX)[2],4)),4) //DDD do Fax
cRegistro += DACONFil (AllTrim(Str(FisGetTel(SM0->M0_FAX)[3],15)),9) //Fax
cRegistro += DACONFil (Space(6),6)//Caixa Postal
cRegistro += DACONFil (Space(2),2)//UF Caixa Postal
cRegistro += DACONFil (Space(8),8)//Cep Caixa Postal
cRegistro += DACONFil (Space(115),115)//Email
cRegistro += DACONFil ("0000000000", 10)//Reservado

DACONGrava(cRegistro,nHandle)

//Dados do Representante e do Responsแvel
cRegistro := DACONFil ("R03", 4)//Tipo
cRegistro += DACONFil (SubStr(aWizard[3][1],1,150),150) //Nome Representante
cRegistro += DACONFil (SubStr(aWizard[3][2],1,11),11) //CPF Representante
cRegistro += DACONFil (SubStr(aWizard[3][3],1,4),4) //DDD
cRegistro += DACONFil (SubStr(aWizard[3][4],1,9),9) //Telefone
cRegistro += DACONFil (SubStr(aWizard[3][5],1,5),5) //Ramal
cRegistro += DACONFil (SubStr(aWizard[3][6],1,4),4) //DDD Fax
cRegistro += DACONFil (SubStr(aWizard[3][7],1,9),9) //Fax
cRegistro += DACONFil (SubStr(aWizard[3][8],1,115),115) //Email
cRegistro += DACONFil (SubStr(aWizard[3][9],1,150),150) //Nome Responsแvel
cRegistro += DACONFil (SubStr(aWizard[3][10],1,11),11) //CPF Responsแvel
cRegistro += DACONFil (SubStr(aWizard[3][11],1,15),15) //CRC Responsแvel
cRegistro += DACONFil (SubStr(aWizard[3][12],1,2),2) //UF do CRC Responsแvel
cRegistro += DACONFil (SubStr(aWizard[3][13],1,4),4) //DDD
cRegistro += DACONFil (SubStr(aWizard[3][14],1,9),9) //Telefone
cRegistro += DACONFil (SubStr(aWizard[3][15],1,5),5) //Ramal
cRegistro += DACONFil (SubStr(aWizard[3][16],1,4),4) //DDD Fax
cRegistro += DACONFil (SubStr(aWizard[3][17],1,9),9) //Fax
cRegistro += DACONFil (SubStr(aWizard[3][18],1,115),115) //Email
cRegistro += DACONFil ("0000000000", 10)//Reservado

DACONGrava(cRegistro,nHandle)

RestArea(aAreaSM0)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG04Aณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 04A                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG04A(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG04A(nHandle,aMes,nTotReg)
Local cMes		:= ""
Local nMes		:= 0
Local cCod		:= ""
Local nI 		:= 0
Local cRegistro := ""

	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		nMes := aMes[nI,1]
		cMes := StrZero(nMes,2)
		dbSelectArea("TMP")
		If dbSeek(cMes)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFicha 04A -Cadastro de Pordutos Sujeitos a Alํquotas Diferenciadas 	ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cCod := TMP->CODIGO
			While !Eof() .And. TMP->MES == cMes
				While !Eof() .And. TMP->MES == cMes .And. TMP->CODIGO == cCod
					dbSelectArea("TMP")
					dbSkip()
				Enddo
				
				nTotReg++
				cRegistro := DACONFil ("R04A", 4)
				cRegistro += DACONFil (Replicate("0",9-Len(AllTrim(cCod)))+AllTrim(cCod),9)// C๓digo Produto
	       		cRegistro += DACONFil ("0000000000", 10)//Reservado	
	       		
				DACONGrava(cRegistro,nHandle)
				
				cCod 	:= TMP->CODIGO		

			Enddo
		Endif
	Next	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG05Aณ Autor ณLuccas Curcioณ Data ณ17.01.2011          ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 05A                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG05A(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG05A(nHandle,aMes,nTotReg)
Local cMes		:= ""
Local nMes		:= 0
Local cCod		:= ""
Local nI 		:= 0
Local cRegistro := ""

	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		nMes := aMes[nI,1]
		cMes := StrZero(nMes,2)
		dbSelectArea("T01")
		If dbSeek(cMes)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFicha 05A -Cadastro de Produtos Sujeitos a Alํquotas por Unidade de Medida 	ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cCod := T01->CODIGO
			While !Eof() .And. T01->MES == cMes
				While !Eof() .And. T01->MES == cMes .And. T01->CODIGO == cCod
					dbSelectArea("T01")
					dbSkip()
				Enddo
				
				nTotReg++
				cRegistro := DACONFil ("R05A", 4)
				cRegistro += DACONFil (Replicate("0",9-Len(AllTrim(cCod)))+AllTrim(cCod),9)// C๓digo Produto
	       		cRegistro += DACONFil ("0000000000", 10)//Reservado	
	       		
				DACONGrava(cRegistro,nHandle)
				
				cCod 	:= T01->CODIGO		

			Enddo
		Endif
	Next	
Return
     
     
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG06Aณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 06A                 บฑฑ
ฑฑบ- Receita Tributada Mercado Interno 							         บฑฑ
ฑฑบ- Receita de Exporta็ใo             							         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG06A(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG06A(nHandle,aMes,nTotReg,nVAgrDes,aMercado)
Local nI := 0
Local cRegistro   := ""
Local nPercInt    := 0
Local nPercExt    := 0
Local nPercNTr    := 0
Local nTotVlMI    := 0
Local nTotVlEX    := 0
Local nAjusMI     := 0
Local nToCreMI    := 0
Local nAjusEX     := 0
Local nToCreEX    := 0
Local nAjusNT     := 0
Local nToCreNT    := 0
Local nTotVlNTr := 0 
Default nVAgrDes  := 0


//Varrer o array por m๊s
For nI:=1 To Len(aMes)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณApuracao - Regime Nao Cumulativo  - 06A - Aquisi็๕es no Mercado Interno ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//Nใo se aplica o percentual de proporcao nas notas fiscais devolvidas(aMes[nI][2][7][1] / aMes[nI][2][7][2] / aMes[nI][2][41][1]
	nTotVlMI :=0
	nTotVlMI += aMes[nI][2][3][1]+aMes[nI][2][4][1]+aMes[nI][2][6][1]+aMes[nI][2][5][1]+aMes[nI][2][20][1]+aMes[nI][2][21][1]+aMes[nI][2][22][1]+aMes[nI][2][23][1]+aMes[1][2][40][1]+aMes[1][2][49][1]+aMercado[02][01]
	nTotVlEX :=0	
	nTotVlEX += aMes[nI][2][3][2]+aMes[nI][2][4][2]+aMes[nI][2][6][2]+aMes[nI][2][5][2]+aMes[nI][2][20][2]+aMes[nI][2][21][2]+aMes[nI][2][22][2]+aMes[nI][2][23][2]+aMes[1][2][37][1]
    nTotVlNTr := 0    
    nTotVlNTr += aMes[nI][2][3][3] 

    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCalcula o percentual em relacao ao total faturado de vendas ao mercadoณ
	//ณinterno e vendas ao mercado externo.                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If aMes[nI][2][17][1] <> 0 .Or. aMes[nI][2][18][1] <> 0 .Or. aMes[nI][2][36][1] <> 0
		nPercInt := aMes[nI][2][17][1] / (aMes[nI][2][17][1] + aMes[nI][2][18][1] + aMes[nI][2][36][1])
		nPercExt := aMes[nI][2][18][1] / (aMes[nI][2][17][1] + aMes[nI][2][18][1] + aMes[nI][2][36][1])
		nPercNTr := aMes[nI][2][36][1] / (aMes[nI][2][17][1] + aMes[nI][2][18][1] + aMes[nI][2][36][1])
	Else                                  
       	nPercInt := 1
       	nPercNTr := 1
	Endif
	

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColuna Receita Tributada Mercado Interno	 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nTotReg++
	cRegistro := DACONFil ("R06A", 4)
	cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
	cRegistro += DACONFil ("01", 2)//Coluna
	
    //01.Bens para Revendas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][3][1]+aMes[nI][2][3][2])*nPercInt), 14, 2), ".", ""), 14)

    //02.Bens Utilizados como Insumos
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][4][1]+aMes[nI][2][4][2])*nPercInt), 14, 2), ".", ""), 14)

    //03.Servicos Utilizados como Insumos
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][6][1]+aMes[nI][2][6][2])*nPercInt), 14, 2), ".", ""), 14)

    //04.Despesas de Energia Eletrica
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][5][1]+aMes[nI][2][5][2])*nPercInt + aMercado[01][01]), 14, 2), ".", ""), 14)

    //05.Despesa de Alugueis de Predios Locados de Pessoas Juridicas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][20][1]+aMes[nI][2][20][2])*nPercInt + aMercado[02][01]), 14, 2), ".", ""), 14)

    //06.Despesas de Alugueis de Maq./Equip. Locados de Pessoas Juridicas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][21][1]+aMes[nI][2][21][2])*nPercInt + aMercado[03][01]), 14, 2), ".", ""), 14)

    //07.Despesas de Armazenagem e Frete na Operacao de Venda
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][23][1]+aMes[nI][2][23][2])*nPercInt), 14, 2), ".", ""), 14)
    


	//08.Despesas de Contraprestacoes de Arrendamento Mercantil
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//09.Sobre Bens do Ativo Imobilizado(Com Base nos Encargos de Deprecia็ใo)
	cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][49][1]*nPercInt, 14, 2), ".", ""), 14)
	

	//10.Sobre Bens do Ativo Imobilizado(Com Base no Valor de Aquisi็ใo)
	cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][40][1]*nPercInt), 14, 2), ".", ""), 14)
	
	//11.Encargos de Amortiza็ใo de Edifica็๕es e Benfeitorias
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
    //12.Devolucoes de Vendas Sujeitas a Aliquota de 1,65%/7,6% (Proc.Automatico)
    cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][7][1]), 14, 2), ".", ""), 14)

    //13.Outras Operacoes com Direito a Credito
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][22][1]+aMes[nI][2][22][2])*nPercInt), 14, 2), ".", ""), 14)
    
    //14.BASE DE CALCULO DOS CREDITOS
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((nTotVlMI+nVAgrDes)*nPercInt)+aMes[nI][2][7][1], 14, 2), ".", ""), 14)
    
    //15.Creditos a Descontar"
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((((nTotVlMI+nVAgrDes)*nPercInt)+aMes[nI][2][7][1])*(0.0165)), 14, 2), ".", ""), 14)
  
    //16.Creditos Calculados a Aliquotas diferenciadas  - Pis / Cofins   
	cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][1][1]*nPercInt, 14, 2), ".", ""), 14)// Aliquota diferenciada  Pis

	//17.Creditos Calculados por Unidade de Produto
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//18.Cr้ditos da Atividade de Transporte de Cargas - Subcontr.Servi็os
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//19.Credito Presumido Relativo a Estoque de Abertura
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//20.Creditos da Atividade Imobiliaria
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//21.Outros Cr้ditos a Descontar
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//22.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)

	nAjusMI	:= ((aMes[nI][2][10][1]+aMes[nI][2][21][2])*nPercInt)*(0.0165)
	nToCreMI := (((((nTotVlMI+nVAgrDes)*nPercInt)+aMes[nI][2][7][1])*(0.0165))+(aMes[nI][2][1][1]))-nAjusMI

	//23.(-)Ajustes Negativos de Creditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (nAjusMI, 14, 2), ".", ""), 14)
		
	//"24.TOTAL DE CREDITOS APURADOS APOS AJUSTES"
	cRegistro+= DACONFil ("0"+StrTran (StrZero (nToCreMI, 14, 2), ".", ""), 14)
	
	//25.Calculados a Alํquota de 0,9900%
	cRegistro+= DACONFil ("0"+StrTran (StrZero ((((aMes[nI][2][52][1]+aMes[nI][2][52][2])*nPercInt)*0.0099), 14, 2), ".", ""), 14)
	//26.Calculados a Alํquota de 0,5775%
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//27.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//28.(-)Ajustes Negativos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//29.TOTAL DE CRษDITOS PRESUMIDOS - ATIVIDADES AGROINDUSTRIAIS, APำS AJUSTES
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//30.Cr้ditos Apurados
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//31.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//32.(-)Ajustes Negativos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//33.TOTAL DE CREDITOS DECORRENTES DA AQUISICAO DE EMBALAGENS PARA REVENDA, APOS AJUSTES
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
	cRegistro += DACONFil ("00000000000000000000000000000000000000", 38)//Reservado
	cRegistro += DACONFil ("0000000000", 10)//Reservado
	
	DACONGrava(cRegistro,nHandle)  
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColuna Receita Nใo Tributada Mercado Interno	 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nTotReg++
	cRegistro := DACONFil ("R06A", 4)
	cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
	cRegistro += DACONFil ("02", 2)//Coluna
	
    //01.Bens para Revendas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][3][3])*nPercNTr), 14, 2), ".", ""), 14)

    //02.Bens Utilizados como Insumos
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][4][3])*nPercNTr), 14, 2), ".", ""), 14)

    //03.Servicos Utilizados como Insumos
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][6][3])*nPercNTr), 14, 2), ".", ""), 14)

    //04.Despesas de Energia Eletrica
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][5][3])*nPercNTr + aMercado[01][02]), 14, 2), ".", ""), 14)

    //05.Despesa de Alugueis de Predios Locados de Pessoas Juridicas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][20][3])*nPercNTr + aMercado[02][02]), 14, 2), ".", ""), 14)

    //06.Despesas de Alugueis de Maq./Equip. Locados de Pessoas Juridicas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][21][3])*nPercNTr + aMercado[03][02]), 14, 2), ".", ""), 14)

    //07.Despesas de Armazenagem e Frete na Operacao de Venda
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][23][3])*nPercNTr), 14, 2), ".", ""), 14)
    


	//08.Despesas de Contraprestacoes de Arrendamento Mercantil
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//09.Sobre Bens do Ativo Imobilizado(Com Base nos Encargos de Deprecia็ใo)
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	

	//10.Sobre Bens do Ativo Imobilizado(Com Base no Valor de Aquisi็ใo)
	cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][40][3]*nPercNTr), 14, 2), ".", ""), 14)
	
	//11.Encargos de Amortiza็ใo de Edifica็๕es e Benfeitorias
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
    //12.Devolucoes de Vendas Sujeitas a Aliquota de 1,65%/7,6% (Proc.Automatico)
    cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][50][3]), 14, 2), ".", ""), 14)

    //13.Outras Operacoes com Direito a Credito
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][22][3])*nPercNTr), 14, 2), ".", ""), 14)
    
    //14.BASE DE CALCULO DOS CREDITOS
    cRegistro+= DACONFil ("0"+StrTran (StrZero ((nTotVlNTr*nPercNTr)+aMes[nI][2][50][3], 14, 2), ".", ""), 14)
    
    //15.Creditos a Descontar"
    cRegistro+= DACONFil ("0"+StrTran (StrZero ((((nTotVlNTr*nPercNTr)+aMes[nI][2][50][3])*(0.0165)), 14, 2), ".", ""), 14)
  
    //16.Creditos Calculados a Aliquotas diferenciadas  - Pis / Cofins   
	cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][1][3]*nPercNTr, 14, 2), ".", ""), 14)// Aliquota diferenciada  Pis

	//17.Creditos Calculados por Unidade de Produto
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//18.Cr้ditos da Atividade de Transporte de Cargas - Subcontr.Servi็os
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//19.Credito Presumido Relativo a Estoque de Abertura
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//20.Creditos da Atividade Imobiliaria
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//21.Outros Cr้ditos a Descontar
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//22.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)

	nAjusNT := ((aMes[nI][2][10][1]+aMes[nI][2][21][2])*nPercNTr)*(0.0165)
	nToCreNT := (((((nTotVlMI)*nPercNTr)+aMes[nI][2][50][1])*(0.0165))+(aMes[nI][2][1][1]))-nAjusNT
		
	//23.(-)Ajustes Negativos de Creditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (nAjusNT, 14, 2), ".", ""), 14)
		
	//"24.TOTAL DE CREDITOS APURADOS APOS AJUSTES"
	cRegistro+= DACONFil ("0"+StrTran (StrZero (nToCreNT, 14, 2), ".", ""), 14)
	
	//25.Calculados a Alํquota de 0,9900%
 	cRegistro+= DACONFil ("0"+StrTran (StrZero ((((aMes[nI][2][52][3])*nPercNTr)*0.0099), 14, 2), ".", ""), 14)
	//26.Calculados a Alํquota de 0,5775%
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//27.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//28.(-)Ajustes Negativos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//29.TOTAL DE CRษDITOS PRESUMIDOS - ATIVIDADES AGROINDUSTRIAIS, APำS AJUSTES
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//30.Cr้ditos Apurados
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//31.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//32.(-)Ajustes Negativos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//33.TOTAL DE CREDITOS DECORRENTES DA AQUISICAO DE EMBALAGENS PARA REVENDA, APOS AJUSTES
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
	cRegistro += DACONFil ("00000000000000000000000000000000000000", 38)//Reservado
	cRegistro += DACONFil ("0000000000", 10)//Reservado
	
	DACONGrava(cRegistro,nHandle)

	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColuna Receita de Exporta็ใo	 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nTotReg++
	cRegistro := DACONFil ("R06A", 4)
	cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
	cRegistro += DACONFil ("03", 2)//Coluna

    //01.Bens para Revendas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][3][1]+aMes[nI][2][3][2])*nPercExt), 14, 2), ".", ""), 14)

    //02.Bens Utilizados como Insumos
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][4][1]+aMes[nI][2][4][2])*nPercExt), 14, 2), ".", ""), 14)

    //03.Servicos Utilizados como Insumos
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][6][1]+aMes[nI][2][6][2])*nPercExt), 14, 2), ".", ""), 14)

    //04.Despesas de Energia Eletrica
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][5][1]+aMes[nI][2][5][2])*nPercExt + aMercado[01][03]), 14, 2), ".", ""), 14)

    //05.Despesa de Alugueis de Predios Locados de Pessoas Juridicas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][20][1]+aMes[nI][2][20][2])*nPercExt + aMercado[02][03]), 14, 2), ".", ""), 14)

    //06.Despesas de Alugueis de Maq./Equip. Locados de Pessoas Juridicas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][21][1]+aMes[nI][2][21][2])*nPercExt + aMercado[03][03]), 14, 2), ".", ""), 14)

    //07.Despesas de Armazenagem e Frete na Operacao de Venda
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][23][1]+aMes[nI][2][23][2])*nPercExt), 14, 2), ".", ""), 14)
    


	//08.Despesas de Contraprestacoes de Arrendamento Mercantil
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//09.Sobre Bens do Ativo Imobilizado(Com Base nos Encargos de Deprecia็ใo)
	cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][49][1]*nPercExt, 14, 2), ".", ""), 14)
	

	//10.Sobre Bens do Ativo Imobilizado(Com Base no Valor de Aquisi็ใo)
	cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][37][1]*nPercExt), 14, 2), ".", ""), 14)
	
	//11.Encargos de Amortiza็ใo de Edifica็๕es e Benfeitorias
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
    //12.Devolucoes de Vendas Sujeitas a Aliquota de 1,65%/7,6% (Proc.Automatico)
    cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][7][2]), 14, 2), ".", ""), 14)

    //13.Outras Operacoes com Direito a Credito
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][22][1]+aMes[nI][2][22][2])*nPercExt), 14, 2), ".", ""), 14)
    
    //14.BASE DE CALCULO DOS CREDITOS
    cRegistro+= DACONFil ("0"+StrTran (StrZero ((nTotVlEX*nPercExt)+aMes[nI][2][7][2], 14, 2), ".", ""), 14)
    
    //15.Creditos a Descontar"
    cRegistro+= DACONFil ("0"+StrTran (StrZero ((((nTotVlEX*nPercExt)+aMes[nI][2][7][2])*(0.0165)), 14, 2), ".", ""), 14)
  
    //16.Creditos Calculados a Aliquotas diferenciadas  - Pis / Cofins   
	cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][1][2]*nPercExt, 14, 2), ".", ""), 14)// Aliquota diferenciada  Pis

	//17.Creditos Calculados por Unidade de Produto
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//18.Cr้ditos da Atividade de Transporte de Cargas - Subcontr.Servi็os
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//19.Credito Presumido Relativo a Estoque de Abertura
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//20.Creditos da Atividade Imobiliaria
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//21.Outros Cr้ditos a Descontar
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//22.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)

	nAjusEX	:= ((aMes[nI][2][10][1]+aMes[nI][2][21][2])*nPercExt)*(0.0165)
	nToCreEX := ((((nTotVlEX*nPercExt)+aMes[nI][2][7][2])*(0.0165))+(aMes[nI][2][1][2]))-nAjusEX
	

	//23.(-)Ajustes Negativos de Creditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (nAjusEX, 14, 2), ".", ""), 14)
		
	//"24.TOTAL DE CREDITOS APURADOS APOS AJUSTES"
	cRegistro+= DACONFil ("0"+StrTran (StrZero (nToCreEX, 14, 2), ".", ""), 14)
	
	//25.Calculados a Alํquota de 0,9900%  
	cRegistro+= DACONFil ("0"+StrTran (StrZero ((((aMes[nI][2][52][1]+aMes[nI][2][52][2])*nPercExt)*0.0099), 14, 2), ".", ""), 14)
	
	//26.Calculados a Alํquota de 0,5775%
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//27.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//28.(-)Ajustes Negativos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//29.TOTAL DE CRษDITOS PRESUMIDOS - ATIVIDADES AGROINDUSTRIAIS, APำS AJUSTES
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//30.Cr้ditos Apurados
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//31.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//32.(-)Ajustes Negativos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//33.TOTAL DE CREDITOS DECORRENTES DA AQUISICAO DE EMBALAGENS PARA REVENDA, APOS AJUSTES
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
	cRegistro += DACONFil ("00000000000000000000000000000000000000", 38)//Reservado
	cRegistro += DACONFil ("0000000000", 10)//Reservado
	
	DACONGrava(cRegistro,nHandle)
	
Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG06Bณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 06B colunas:        บฑฑ
ฑฑบ- Receita Tributada Mercado Interno 							         บฑฑ
ฑฑบ- Receita de Exporta็ใo             							         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG06B(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG06B(nHandle,aMes,nTotReg)
Local nI := 0
Local cRegistro   := ""
Local nPercInt    := 0
Local nPercExt    := 0
Local nTotVlMI    := 0
Local nAjusMI     := 0
Local nToCreMI    := 0
Local nAjusEX     := 0
Local nToCreEX    := 0
Local nAjusNT     := 0
Local nToCreNT    := 0

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIMPORTACAO - REGIME NAO CUMULATIVO - 06B	Importa็ใo  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If mv_par09 == 2
	
	
		//Varrer o array por m๊s
		For nI:=1 To Len(aMes)
	
			nTotVlMI :=0
			nTotVlMI += aMes[nI][3][3][1]+aMes[nI][3][4][1]+aMes[nI][3][6][1]+aMes[nI][3][5][1]+aMes[nI][3][20][1]+aMes[nI][3][22][1]+aMes[nI][2][40][1]+ aMes[nI][2][49][1]
		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCalcula o percentual em relacao ao total faturado de vendas ao mercadoณ
			//ณinterno e vendas ao mercado externo.                                  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If aMes[nI][2][17][1] <> 0 .Or. aMes[nI][2][18][1] <> 0 .Or. aMes[nI][2][36][1] <> 0
				nPercInt := aMes[nI][2][17][1] / (aMes[nI][2][17][1] + aMes[nI][2][18][1])
				nPercExt := aMes[nI][2][18][1] / (aMes[nI][2][17][1] + aMes[nI][2][18][1])
				nPercNTr := aMes[nI][2][36][1] / (aMes[nI][2][17][1] + aMes[nI][2][18][1] + aMes[nI][2][36][1])
			Else
		       	nPercInt := 1
		       	nPercExt := 0
		       	nPercNTr := 0
			Endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณColuna Receita Tributada Mercado Interno	 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nTotReg++
			cRegistro := DACONFil ("R06B", 4)
			cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
			cRegistro += DACONFil ("01", 2)//Coluna
			
			// "01.Bens para Revenda"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][3][1]*nPercInt, 14, 2), ".", ""), 14)
			
			// "02.Bens Utilizados como Insumos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][4][1]*nPercInt, 14, 2), ".", ""), 14)
			
			// "03.Servicos Utilizados como Insumos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][6][1]*nPercInt, 14, 2), ".", ""), 14)
			
			//"04.Despesas de Energia Eletrica"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][5][1]*nPercInt, 14, 2), ".", ""), 14)
			
			//"05.Despesas de Alugueis de Predios"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][20][1]*nPercInt, 14, 2), ".", ""), 14)		
			
			//"06.Sobre Bens do Ativo Imobilizado(Com Base nos Encargos de Deprecia็ใo)"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][49][1]*nPercInt, 14, 2), ".", ""), 14)
			
			 //"07.Sobre Bens do Ativo Imobilizado(Com Base no Valor de Aquisi็ใo)"
	 		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][40][1]*nPercInt, 14, 2), ".", ""), 14)
			 
			//"08.Outras Operacoes com Direito a Credito"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][22][1]*nPercInt, 14, 2), ".", ""), 14)		
			
			//"09.BASE DE CALCULO DOS CREDITOS"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nTotVlMI*nPercInt, 14, 2), ".", ""), 14)
			
			//"10.Creditos a Descontar"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (((nTotVlMI*nPercInt)*(0.0165)), 14, 2), ".", ""), 14)
			
			// "APURACAO DE OUTROS CREDITOS"
			
			//"11.Creditos Calculados a Aliquotas Diferenciadas"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][1][1]*nPercInt, 14, 2), ".", ""), 14)			
				
			//"12.Creditos Calculados por Unidade de Medida de Produto"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"13.Credito presumido Relat. Estoque de Abertura - Alcool"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"14.Creditos da Atividade Imobiliแria"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"15.Outros Creditos a Descontar"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"16.Ajustes Positivos de Creditos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
			nAjusMI	:= ((aMes[nI][3][10][1])*nPercInt)*(0.0165)
			nToCreMI := ((((nTotVlMI)*nPercInt)*(0.0165))+(aMes[nI][3][1][1]))-nAjusMI
			
			//"17.(-)Ajustes Negativos de Creditos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nAjusMI, 14, 2), ".", ""), 14)
			
			//"18.TOTAL DE CREDITOS APURADOS APOS AJUSTES"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nToCreMI, 14, 2), ".", ""), 14)
			
			cRegistro += DACONFil (Replicate("0",248), 248)//Reservado
			cRegistro += DACONFil ("0000000000", 10)//Reservado
			
			DACONGrava(cRegistro,nHandle)
			

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณColuna Receita Nใo Tributada Mercado Interno	 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nTotReg++
			cRegistro := DACONFil ("R06B", 4)
			cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
			cRegistro += DACONFil ("02", 2)//Coluna
			
			// "01.Bens para Revenda"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][3][1]*nPercNTr, 14, 2), ".", ""), 14)
			
			// "02.Bens Utilizados como Insumos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][4][1]*nPercNTr, 14, 2), ".", ""), 14)
			
			// "03.Servicos Utilizados como Insumos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][6][1]*nPercNTr, 14, 2), ".", ""), 14)
			
			//"04.Despesas de Energia Eletrica"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][5][1]*nPercNTr, 14, 2), ".", ""), 14)
			
			//"05.Despesas de Alugueis de Predios"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][20][1]*nPercNTr, 14, 2), ".", ""), 14)		
			
			//"06.Sobre Bens do Ativo Imobilizado(Com Base nos Encargos de Deprecia็ใo)"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			 //"07.Sobre Bens do Ativo Imobilizado(Com Base no Valor de Aquisi็ใo)"
	 		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][40][1]*nPercNTr, 14, 2), ".", ""), 14)
			 
			//"08.Outras Operacoes com Direito a Credito"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][22][1]*nPercNTr, 14, 2), ".", ""), 14)		
			
			//"09.BASE DE CALCULO DOS CREDITOS"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nTotVlMI*nPercNTr, 14, 2), ".", ""), 14)
			
			//"10.Creditos a Descontar"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (((nTotVlMI*nPercNTr)*(0.0165)), 14, 2), ".", ""), 14)
			
			// "APURACAO DE OUTROS CREDITOS"
			
			//"11.Creditos Calculados a Aliquotas Diferenciadas"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][1][1]*nPercNTr, 14, 2), ".", ""), 14)			
				
			//"12.Creditos Calculados por Unidade de Medida de Produto"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"13.Credito presumido Relat. Estoque de Abertura - Alcool"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"14.Creditos da Atividade Imobiliแria"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"15.Outros Creditos a Descontar"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"16.Ajustes Positivos de Creditos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
			nAjusNT	:= ((aMes[nI][3][10][1])*nPercNTr)*(0.0165)
			nToCreNT := ((((nTotVlMI)*nPercNTr)*(0.0165))+(aMes[nI][3][1][1]))-nAjusNT
			
			//"17.(-)Ajustes Negativos de Creditos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nAjusNT, 14, 2), ".", ""), 14)
			
			//"18.TOTAL DE CREDITOS APURADOS APOS AJUSTES"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nToCreNT, 14, 2), ".", ""), 14)
			
			cRegistro += DACONFil (Replicate("0",248), 248)//Reservado
			cRegistro += DACONFil ("0000000000", 10)//Reservado
			
			DACONGrava(cRegistro,nHandle)
			
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณColuna Receita de Exporta็ใo	 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nTotReg++
			cRegistro := DACONFil ("R06B", 4)
			cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
			cRegistro += DACONFil ("03", 2)//Coluna
			
			// "01.Bens para Revenda"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][3][1]*nPercExt, 14, 2), ".", ""), 14)
			
			// "02.Bens Utilizados como Insumos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][4][1]*nPercExt, 14, 2), ".", ""), 14)
			
			// "03.Servicos Utilizados como Insumos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][6][1]*nPercExt, 14, 2), ".", ""), 14)
			
			//"04.Despesas de Energia Eletrica"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][5][1]*nPercExt, 14, 2), ".", ""), 14)
			
			//"05.Despesas de Alugueis de Predios"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][20][1]*nPercExt, 14, 2), ".", ""), 14)		
			
			//"06.Sobre Bens do Ativo Imobilizado(Com Base nos Encargos de Deprecia็ใo)"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][49][1]*nPercExt, 14, 2), ".", ""), 14)
			
			 //"07.Sobre Bens do Ativo Imobilizado(Com Base no Valor de Aquisi็ใo)"
	 		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][37][1]*nPercExt, 14, 2), ".", ""), 14)
			 
			//"08.Outras Operacoes com Direito a Credito"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][22][1]*nPercExt, 14, 2), ".", ""), 14)		
			
			//"09.BASE DE CALCULO DOS CREDITOS"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nTotVlMI*nPercExt, 14, 2), ".", ""), 14)
			
			//"10.Creditos a Descontar"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (((nTotVlMI*nPercExt)*(0.0165)), 14, 2), ".", ""), 14)
			
			// "APURACAO DE OUTROS CREDITOS"
			
			//"11.Creditos Calculados a Aliquotas Diferenciadas"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][1][1]*nPercExt, 14, 2), ".", ""), 14)			
				
			//"12.Creditos Calculados por Unidade de Medida de Produto"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"13.Credito presumido Relat. Estoque de Abertura - Alcool"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"14.Creditos da Atividade Imobiliแria"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"15.Outros Creditos a Descontar"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"16.Ajustes Positivos de Creditos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
			nAjusEX	:= ((aMes[nI][3][10][1])*nPercExt)*(0.0165)
			nToCreEX := ((((nTotVlMI)*nPercExt)*(0.0165))+(aMes[nI][3][1][1]))-nAjusEX
			
			//"17.(-)Ajustes Negativos de Creditos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nAjusEX, 14, 2), ".", ""), 14)
			
			//"18.TOTAL DE CREDITOS APURADOS APOS AJUSTES"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nToCreEX, 14, 2), ".", ""), 14)
			
			cRegistro += DACONFil (Replicate("0",248), 248)//Reservado
			cRegistro += DACONFil ("0000000000", 10)//Reservado
			
			DACONGrava(cRegistro,nHandle)
		 
		Next
	EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG07Aณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 07A colunas:        บฑฑ
ฑฑบ- Receita Tributada Mercado Interno 							         บฑฑ
ฑฑบ- Receita de Exporta็ใo             							         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG07A(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG07A(nHandle,aMes,nTotReg)
Local nI := 0
Local cRegistro   := ""


	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFicha 07A - Calculo Pis/pasep - Regime Nao Cumulativo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	   
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Receita  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R07A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("01", 2)//Coluna Receita
		
		
		//Receita de Vendas
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][8][1]+aMes[nI][2][51][1], 14, 2), ".", ""), 14)
		
		//Demais Receitas --Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][9][1]+aMes[nI][2][38][1]), 14, 2), ".", ""), 14)
		
		//Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 1,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"04.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][29][1], 14, 2), ".", ""), 14)
		
		//"05.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][30][1]+aMes[nI][2][42][1], 14, 2), ".", ""), 14)
		
		//"06.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][31][1]+aMes[nI][2][43][1], 14, 2), ".", ""), 14)
		
		//"07.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][27][1]+aMes[nI][2][44][1], 14, 2), ".", ""), 14)	
		
		//"08.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][32][1]+aMes[nI][2][45][1], 14, 2), ".", ""), 14)	
		
		//"09.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][33][1]+aMes[nI][2][46][1], 14, 2), ".", ""), 14)	
		
		//"10.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][34][1]+aMes[nI][2][47][1], 14, 2), ".", ""), 14)	
		
		//"11.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][35][1]+aMes[nI][2][48][1], 14, 2), ".", ""), 14)
		
		//"12.CONTRIBUICAO PIS/PASEP -FOLHA DE SALARIOS"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
		cRegistro += DACONFil (Replicate("0",332), 332)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado                       
		DACONGrava(cRegistro,nHandle)
		             
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Base de Cแlculo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R07A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("02", 2)//Coluna
		
		//Receita de Vendas
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][8][1]+aMes[nI][2][51][1]-(aMes[nI][2][19][1]+aMes[nI][2][15][1]), 14, 2), ".", ""), 14)
		
		//Demais Receitas --Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][9][1]+aMes[nI][2][38][1])-aMes[nI][2][38][4], 14, 2), ".", ""), 14)
		
		//Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 1,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"04.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"05.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"06.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"07.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"08.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"09.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"10.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"11.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"12.CONTRIBUICAO PIS/PASEP -FOLHA DE SALARIOS"
		If lPisFol .Or. lPisFolSN
		    cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][36][2], 14, 2), ".", ""), 14)
		Else
	   		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		Endif	
		cRegistro += DACONFil (Replicate("0",332), 332)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado    
		DACONGrava(cRegistro,nHandle)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Contribui็ใo   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R07A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("03", 2)//Coluna
		
		
		//Receita de Vendas
		cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][8][1]+aMes[nI][2][51][1])-(aMes[nI][2][19][1]+aMes[nI][2][15][1]))*0.0165, 14, 2), ".", ""), 14)
		
		//Demais Receitas --Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][9][1]+aMes[nI][2][38][1]) - (aMes[nI][2][11][1]+aMes[nI][2][16][1]))*0.0165, 14, 2), ".", ""), 14)
		
		//Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 1,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][8][1]+aMes[nI][2][51][1])-(aMes[nI][2][19][1]+aMes[nI][2][15][1]))*0.0165, 14, 2), ".", ""), 14)
		
		//"04.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"05.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"06.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"07.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"08.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"09.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"10.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"11.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"12.CONTRIBUICAO PIS/PASEP -FOLHA DE SALARIOS"
		If lPisFol .Or. lPisFolSN
		    cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][36][2]*0.01, 14, 2), ".", ""), 14)
		Else
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)		
		Endif	
		cRegistro += DACONFil (Replicate("0",332), 332)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado	
		DACONGrava(cRegistro,nHandle)
		
	Next
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG07Bณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 07A colunas:        บฑฑ
ฑฑบ- Receita Tributada Mercado Interno 							         บฑฑ
ฑฑบ- Receita de Exporta็ใo             							         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG07B(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG07B(nHandle,aMes,nTotReg)
Local nI := 0
Local cRegistro   := ""
Local nCont1      :=0
Local nCont2      :=0

	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFicha 07B - Calculo Pis/Pasep - Regime Nao Cumulativo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Receita  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R07B", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("01", 2)//Coluna Receita		
		
		//Receita de Vendas
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][8][1]+aMes[nI][2][51][1], 14, 2), ".", ""), 14)
		
		//Demais Receitas --Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][9][1]+aMes[nI][2][38][1], 14, 2), ".", ""), 14)
		
		//Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 1,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//04.receita de vendas de bens e servi็os - alํq. 0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][12][1]+aMes[nI][2][51][4], 14, 2), ".", ""), 14)
		
		//05.demais receitas - alํq. 0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][13][1]+aMes[nI][2][39][1], 14, 2), ".", ""), 14)
		
		//06.receita tributada no regime de substitui็ใo tributแria - alํq.0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//07.total da contribui็ใo para o pis/pasep apurada a alํquota de 0,65%		
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		
		//"08.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][29][1]+aMes[nI][2][41][1], 14, 2), ".", ""), 14)
		
		//"09.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][30][1]+aMes[nI][2][42][1], 14, 2), ".", ""), 14)
		
		//"10.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][31][1]+aMes[nI][2][43][1], 14, 2), ".", ""), 14)
		
		//"11.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][27][1]+aMes[nI][2][44][1], 14, 2), ".", ""), 14)	
		
		//"12.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][32][1]+aMes[nI][2][45][1], 14, 2), ".", ""), 14)	
		
		//"13.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][33][1]+aMes[nI][2][46][1], 14, 2), ".", ""), 14)	
		
		//"14.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][34][1]+aMes[nI][2][47][1], 14, 2), ".", ""), 14)	
		
		//"15.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][35][1]+aMes[nI][2][48][1], 14, 2), ".", ""), 14)
		
		//"16.CONTRIBUICAO PIS/PASEP -FOLHA DE SALARIOS"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
		cRegistro += DACONFil (Replicate("0",276), 276)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado                       
		DACONGrava(cRegistro,nHandle)
		             
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Base de Cแlculo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R07B", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("02", 2)//Coluna	
	
		//Receita de Vendas
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][8][1]-(aMes[nI][2][19][1]+aMes[nI][2][15][1]), 14, 2), ".", ""), 14)
		
		//Demais Receitas --Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][9][1]+aMes[nI][2][38][1], 14, 2), ".", ""), 14)
		
		//Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 1,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//04.receita de vendas de bens e servi็os - alํq. 0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][12][1]-(aMes[nI][2][14][1]+aMes[nI][2][51][4]), 14, 2), ".", ""), 14) 
		
		//05.demais receitas - alํq. 0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][13][1]+aMes[nI][2][39][1], 14, 2), ".", ""), 14)
		
		//06.receita tributada no regime de substitui็ใo tributแria - alํq.0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//07.total da contribui็ใo para o pis/pasep apurada a alํquota de 0,65%		
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"08.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"09.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"10.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"11.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"12.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"13.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"14.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"15.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"16.CONTRIBUICAO PIS/PASEP -FOLHA DE SALARIOS"                         
		If lPisFol .Or. lPisFolSN
		    cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][36][2], 14, 2), ".", ""), 14)
		Else
    		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		EndIf	
		cRegistro += DACONFil (Replicate("0",276), 276)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado    
		DACONGrava(cRegistro,nHandle)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Contribui็ใo   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R07B", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("03", 2)//Coluna     
	
		nCont1 := (((aMes[nI][2][8][1]+aMes[nI][2][51][1])-(aMes[nI][2][19][1]+aMes[nI][2][15][1])))*(0.0165)
		nCont2 := ((aMes[nI][2][9][1]+aMes[nI][2][38][1])-(aMes[nI][2][11][1]+aMes[nI][2][16][1]))*(0.0165)
		
		//Receita de Vendas
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont1, 14, 2), ".", ""), 14)
		
		//Demais Receitas --Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont2, 14, 2), ".", ""), 14)
		
		//Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 1,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont1+nCont2, 14, 2), ".", ""), 14)
		

		nCont1 := (((aMes[nI][2][12][1]+aMes[nI][2][51][1])-(aMes[nI][2][14][1]+aMes[nI][2][25][1])))*(0.0065)
		nCont2 := ((aMes[nI][2][13][1]+aMes[nI][2][39][1])-(aMes[nI][2][24][1]+aMes[nI][2][26][1]))*(0.0065)
		
		//04.receita de vendas de bens e servi็os - alํq. 0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont1, 14, 2), ".", ""), 14)
		
		//05.demais receitas - alํq. 0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont2, 14, 2), ".", ""), 14)
		
		//06.receita tributada no regime de substitui็ใo tributแria - alํq.0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//07.total da contribui็ใo para o pis/pasep apurada a alํquota de 0,65%		
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont1+nCont2, 14, 2), ".", ""), 14)
		
		
		//"08.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"09.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"10.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"11.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"12.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"13.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"14.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"15.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"16.CONTRIBUICAO PIS/PASEP -FOLHA DE SALARIOS"
		If lPisFol .Or. lPisFolSN
		    cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][36][2]*0.01, 14, 2), ".", ""), 14)
		Else
    		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		Endif	
		cRegistro += DACONFil (Replicate("0",276), 276)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado	
		DACONGrava(cRegistro,nHandle)
		
	Next

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG08Aณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 08A colunas:        บฑฑ
ฑฑบ- Receita Tributada Mercado Interno 							         บฑฑ
ฑฑบ- Receita de Exporta็ใo             							         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG08A(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG08A(nHandle,aMes,nTotReg)
Local nI := 0
Local nCont1      := 0
Local nCont2      := 0
Local cRegistro   := ""


	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFicha 08A - Calculo Pis/Pasep - Regime Cumulativo       ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Receita  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R08A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("01", 2)//Coluna Receita	
		
		//01.Receita de Vendas de Bens e Servi็os - Aliquota 0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][8][2]+aMes[nI][2][51][1], 14, 2), ".", ""), 14)
		
		//02.Demais Receitas - - Aliquota 0,65% -Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][9][2]+aMes[nI][2][39][1], 14, 2), ".", ""), 14)
		
		//03.receita tributada no regime de substitui็ใo tributแria - alํq.0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//04.Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"05.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][29][2]+aMes[nI][2][41][1], 14, 2), ".", ""), 14)
		
		//"06.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][30][2]+aMes[nI][2][42][1], 14, 2), ".", ""), 14)
		
		//"07.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][31][2]+aMes[nI][2][43][1], 14, 2), ".", ""), 14)
		
		//"08.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][27][2]+aMes[nI][2][44][1], 14, 2), ".", ""), 14)	
		
		//"09.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][32][2]+aMes[nI][2][45][1], 14, 2), ".", ""), 14)	
		
		//"10.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][33][2]+aMes[nI][2][46][1], 14, 2), ".", ""), 14)	
		
		//"11.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][34][2]+aMes[nI][2][47][1], 14, 2), ".", ""), 14)	
		
		//"12.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][35][2]+aMes[nI][2][48][1], 14, 2), ".", ""), 14)
		
		//"13.CONTRIBUICAO PIS/PASEP -FOLHA DE SALARIOS"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
		cRegistro += DACONFil (Replicate("0",318), 318)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado                       
		DACONGrava(cRegistro,nHandle)
	             		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Base de Cแlculo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R08A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("02", 2)//Coluna
				
		//01.Receita de Vendas de Bens e Servi็os - Aliquota 0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][8][2]-(aMes[nI][2][19][2]+aMes[nI][2][15][2])), 14, 2), ".", ""), 14)                                                                  
		
		//02.Demais Receitas - - Aliquota 0,65% -Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][9][2]+aMes[nI][2][39][1], 14, 2), ".", ""), 14)
		
		//03.receita tributada no regime de substitui็ใo tributแria - alํq.0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//04.Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"05.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"06.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"07.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"08.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"09.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"10.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"11.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"12.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"13.CONTRIBUICAO PIS/PASEP -FOLHA DE SALARIOS"
		If lPisFol .Or. lPisFolSN
   			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][36][2], 14, 2), ".", ""), 14)
		Else
    		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		Endif
			
		cRegistro += DACONFil (Replicate("0",318), 318)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado    
		DACONGrava(cRegistro,nHandle)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Contribui็ใo   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R08A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("03", 2)//Coluna
		
		nCont1 := (((aMes[nI][2][8][2]+aMes[nI][2][51][1])-(aMes[nI][2][19][2]+aMes[nI][2][15][2])))*(0.0065)
		nCont2 := ((aMes[nI][2][9][2]+aMes[nI][2][39][1])-(aMes[nI][2][11][2]+aMes[nI][2][16][2]))*(0.0065)
		
		//01.Receita de Vendas de Bens e Servi็os - Aliquota 0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont1, 14, 2), ".", ""), 14)
		
		//02.Demais Receitas - - Aliquota 0,65% -Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont2, 14, 2), ".", ""), 14)
		
		//03.receita tributada no regime de substitui็ใo tributแria - alํq.0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//04.Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 0,65%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont1+nCont2, 14, 2), ".", ""), 14)
		
		//"05.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"06.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"07.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"08.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"09.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"10.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"11.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"12.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"13.CONTRIBUICAO PIS/PASEP -FOLHA DE SALARIOS"
	    If lPisFol .Or. lPisFolSN
		    cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][36][2]*0.01, 14, 2), ".", ""), 14)
		Else
    		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		Endif	
			
		cRegistro += DACONFil (Replicate("0",318), 318)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado	
		DACONGrava(cRegistro,nHandle)
		
	Next
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG09Aณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 09A                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG09A(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG09A(nHandle,aMes,nTotReg,n09A_15,n09A_25)
Local cMes		:= ""
Local nMes		:= 0
Local cCod		:= ""
Local nPis		:= 0
Local nItem1	:= 0
Local nItem2	:= 0
Local nItem3	:= 0
Local nI 		:= 0
Local cRegistro := ""

	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		nMes := aMes[nI,1]
		cMes := StrZero(nMes,2)
		dbSelectArea("TMP")
		If dbSeek(cMes)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFicha 09A -Calculo da Contribui็ใo PIS/PASEP- Alํquotas Diferenciadas 	ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nPis := TMP->PIS
			cCod := TMP->CODIGO
			While !Eof() .And. TMP->MES == cMes
				While !Eof() .And. TMP->MES == cMes .And. TMP->CODIGO == cCod
					Do Case
						Case TMP->ITEM == "01"	;	nItem1 := TMP->VALOR
						Case TMP->ITEM == "02"	;	nItem2 := TMP->VALOR
						Case TMP->ITEM == "03"	;	nItem3 := TMP->VALOR				
					EndCase			
					dbSelectArea("TMP")
					dbSkip()
				Enddo
				
				nTotReg++
				cRegistro := DACONFil ("R09A", 4)
				cRegistro += DACONFil (Replicate("0",9-Len(AllTrim(cCod)))+AllTrim(cCod),9)// C๓digo Produto
				cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
				cRegistro += DACONFil ("0"+StrTran (StrZero (nItem1, 14, 2), ".", ""), 14)//Receita
				cRegistro += DACONFil ("0"+StrTran (StrZero (nItem1-(nItem2+nItem3), 14, 2), ".", ""), 14)//Base de Calculo
				cRegistro += DACONFil (Replicate("0",12), 12)//Quantidade
				cRegistro += DACONFil ("0"+StrTran (StrZero (nPis, 7, 4), ".", ""), 7)//Aliquota
				cRegistro += DACONFil ("0"+StrTran (StrZero ((((nItem1-(nItem2+nItem3))*nPis)/100), 14, 2), ".", ""), 14)//Valor Apurado
	       		cRegistro += DACONFil ("0000000000", 10)//Reservado
	       		
	       		n09A_15   += (((nItem1-(nItem2+nItem3))*nPis)/100)	
	       		
				DACONGrava(cRegistro,nHandle)
				
				nPis 	:= TMP->PIS
				cCod 	:= TMP->CODIGO		
				nItem1	:= 0
				nItem2	:= 0
				nItem3	:= 0
			Enddo
		Endif
	Next	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG10Aณ Autor   ณLuccas Curcioณ   Data ณ17.01.2011      ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 10A                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG10A(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG10A(nHandle,aMes,nTotReg,n10A_15)
Local cMes		:= ""
Local nMes		:= 0
Local cCod		:= ""
Local nPis		:= 0
Local nItem1	:= 0
Local nItem2	:= 0
Local nItem3	:= 0
Local nI 		:= 0
Local cRegistro := ""
Local nQuant    := 0

	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		nMes := aMes[nI,1]
		cMes := StrZero(nMes,2)
		dbSelectArea("T01")
		If dbSeek(cMes)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFicha 10A -Calculo da Contribui็ใo PIS/PASEP- Alํquotas por Unidade de Medidas 	ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nPis := T01->PIS
			cCod := T01->CODIGO
			While !Eof() .And. T01->MES == cMes
				While !Eof() .And. T01->MES == cMes .And. T01->CODIGO == cCod
					nItem1 += T01->VALOR
					nQuant += T01->QUANT
					dbSelectArea("T01")
					dbSkip()
				Enddo
				
				nTotReg++
				cRegistro := DACONFil ("R10A", 4)
				cRegistro += DACONFil (Replicate("0",9-Len(AllTrim(cCod)))+AllTrim(cCod),9)// C๓digo Produto
				cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
				cRegistro += DACONFil ("0"+StrTran (StrZero (nItem1, 14, 2), ".", ""), 14)//Receita
				cRegistro += DACONFil (Replicate("0",14), 14)//Base de Calculo
				cRegistro += DACONFil ("0"+StrTran (StrZero (nQuant, 12, 3), ".", ""), 12)//Quantidade
				cRegistro += DACONFil ("0"+StrTran (StrZero (nPis, 7, 4), ".", ""), 7)//Aliquota
				cRegistro += DACONFil ("0"+StrTran (StrZero (nQuant*nPis, 14, 2), ".", ""), 14)//Valor Apurado
	       		cRegistro += DACONFil ("0000000000", 10)//Reservado
	       		
	       		n10A_15   += nQuant*nPis
	       		
				DACONGrava(cRegistro,nHandle)
				
				nPis 	:= T01->PIS
				cCod 	:= T01->CODIGO		
				nItem1	:= 0
				nItem2	:= 0
				nItem3	:= 0
				nQuant  := 0
			Enddo
		Endif
	Next	
Return 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG11    ณAutor  ณBeatriz Scarpa         ณ Data ณ16.05.2013ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 11 (PIS) e 21(COFINS)บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                     บฑฑ
ฑฑบ          ณ                                                    		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG11()                                                    บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function MREG11(nHandle,aWizard,cTpCon,nTotReg)   

Local cRegistro := ""
Local cCodTpCre := ""
Local cDtPer	:= SubStr(aWizard[2][2],5,2)+SubStr(aWizard[2][2],1,4)  
Local cPerg		:= SubStr(AllTrim(aWizard[2][23]),1,1)
Local aArea		:= GetArea()

Do Case				
	Case cPerg == "1" ; cCodTpCre := "1" 
	Case cPerg == "2" ; cCodTpCre := "4"
	Case cPerg == "3" ; cCodTpCre := "5"
	Case cPerg == "4" ; cCodTpCre := "6"
	Case cPerg == "5" ; cCodTpCre := "9"			
EndCase	

dbSelectArea("CFB")
dbSetOrder(1)

If dbSeek(xFilial("CFB")+cDtPer+cTpCon)
	
	nTotReg++
	cRegistro := DACONFil(IIf(CFB->CFB_TPCON=="PIS","R11 ","R21 "),4) //Tipo
	cRegistro += DACONFil(SubStr(aWizard[2][2],5,2),2) //Mes do diferimento
	cRegistro += DACONFil(SubStr(aWizard[2][2],1,4),4) //Ano do diferimento
	cRegistro += DACONFil("001",3) //Ordem
	cRegistro += DACONFil(Space(14), 14) //CNPJ da Sucedida
	cRegistro += DACONFil(Space(2), 2) //Evento
	cRegistro += DACONFil(Space(8), 8) //Data do evento
	cRegistro += DACONFil(cCodTpCre,1) //Codigo Tipo de Credito
	cRegistro += DACONFil("0"+StrTran(StrZero(CFB->CFB_CONREC,14,2),".",""),14) //Contribuicao Adicionada  
	cRegistro += DACONFil(Replicate("0",14), 14) //Contribuicao diferida
	cRegistro += DACONFil(IIf(cCodTpCre=="9" .And. CFB->CFB_TPCON == "COF",Replicate("0",14),"0"+StrTran(StrZero(CFB->CFB_CREDES,14,2),".","")),14) //Credito adicionado 
	cRegistro += DACONFil(Replicate("0",84), 84) 
	cRegistro += DACONFil ("0000000000", 10)//Reservado 
	
	DACONGrava(cRegistro,nHandle) 

	RestArea(aArea)		
	
EndIf

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG12    ณAutor  ณBeatriz Scarpa         ณ Data ณ16.05.2013ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 12 (PIS) e 22(COFINS)บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                     บฑฑ
ฑฑบ          ณ                                                    		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG12()                                                    บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function MREG12(nHandle,aWizard,cTpCon,nTotReg)   

Local cRegistro := ""
Local cCodTpCre := ""
Local cDtPer	:= SubStr(aWizard[2][2],5,2)+SubStr(aWizard[2][2],1,4)
Local cPerg		:= SubStr(AllTrim(aWizard[2][23]),1,1)
Local aArea		:= GetArea()

Do Case				
	Case cPerg == "1" ; cCodTpCre := "1" 
	Case cPerg == "2" ; cCodTpCre := "4"
	Case cPerg == "3" ; cCodTpCre := "5"
	Case cPerg == "4" ; cCodTpCre := "6"
	Case cPerg == "5" ; cCodTpCre := "9"			
EndCase	

dbSelectArea("CFA")
dbSetOrder(1)

If dbSeek(xFilial("CFA")+cDtPer+cTpCon)                               
    
	nTotReg++
	cRegistro := DACONFil(IIf(CFA->CFA_TPCON=="PIS","R12 ", "R22 "),4) //Tipo  R12-PIS e R22-COFINS
	cRegistro += DACONFil(SubStr(aWizard[2][2],5,2),2) //Mes do diferimento
	cRegistro += DACONFil(SubStr(aWizard[2][2],1,4),4) //Ano do diferimento
	cRegistro += DACONFil("001",3) //Ordem
	cRegistro += DACONFil(Space(14), 14) //CNPJ da Sucedida
	cRegistro += DACONFil(Space(2), 2) //Evento
	cRegistro += DACONFil(Space(8), 8) //Data do evento
	cRegistro += DACONFil(cCodTpCre,1) //Codigo Tipo de Credito
	cRegistro += DACONFil(Replicate("0",14), 14) //Contribuicao Adicionada
	cRegistro += DACONFil("0"+StrTran(StrZero(CFA->CFA_CONDIF,14,2),".",""),14) //Contribuicao diferida
	cRegistro += DACONFil(Replicate("0",70), 70) 
	cRegistro += DACONFil(IIf(cCodTpCre=="9",Replicate("0",14),"0"+StrTran(StrZero(CFA->CFA_CREDIF,14,2),".","")),14) //Credito diferido no mes 
	cRegistro += DACONFil(Replicate("0",14), 14) //Saldo Disponivel
	cRegistro += DACONFil ("0000000000", 10)//Reservado
	
	DACONGrava(cRegistro,nHandle) 
		 
	RestArea(aArea)	

EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG20Aณ Autor   ณLuccas Curcioณ   Data ณ17.01.2011      ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 20A                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG20A(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
 
Static Function MREG20A(nHandle,aMes,nTotReg,n10A_25)
Local cMes		:= ""
Local nMes		:= 0
Local cCod		:= ""
Local nCof		:= 0
Local nItem1	:= 0
Local nItem2	:= 0
Local nItem3	:= 0
Local nI 		:= 0
Local cRegistro := ""
Local nQuant    := 0

	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		nMes := aMes[nI,1]
		cMes := StrZero(nMes,2)
		dbSelectArea("T01")
		If dbSeek(cMes)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFicha 10A -Calculo da Contribui็ใo COFINS- Alํquotas por Unidade de Medidas 	ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nCof := T01->COFINS
			cCod := T01->CODIGO
			While !Eof() .And. T01->MES == cMes
				While !Eof() .And. T01->MES == cMes .And. T01->CODIGO == cCod
					nItem1 += T01->VALOR
					nQuant += T01->QUANT
					dbSelectArea("T01")
					dbSkip()
				Enddo
				
				nTotReg++
				cRegistro := DACONFil ("R20A", 4)
				cRegistro += DACONFil (Replicate("0",9-Len(AllTrim(cCod)))+AllTrim(cCod),9)// C๓digo Produto
				cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
				cRegistro += DACONFil ("0"+StrTran (StrZero (nItem1, 14, 2), ".", ""), 14)//Receita
				cRegistro += DACONFil (Replicate("0",14), 14)//Base de Calculo
				cRegistro += DACONFil ("0"+StrTran (StrZero (nQuant, 12, 3), ".", ""), 12)//Quantidade
				cRegistro += DACONFil ("0"+StrTran (StrZero (nCof, 7, 4), ".", ""), 7)//Aliquota
				cRegistro += DACONFil ("0"+StrTran (StrZero (nQuant*nCof, 14, 2), ".", ""), 14)//Valor Apurado
	       		cRegistro += DACONFil ("0000000000", 10)//Reservado
	       		
	       		n10A_25   += nQuant*nCof
	       		
				DACONGrava(cRegistro,nHandle)
				
				nCof 	:= T01->COFINS
				cCod 	:= T01->CODIGO		
				nItem1	:= 0
				nItem2	:= 0
				nItem3	:= 0
				nQuant  := 0
			Enddo
		Endif
	Next	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMREG15A   บAutor  ณLuccas Curcio       บ Data ณ  19/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que monta o registro da ficha 15A                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MREG15A(nHandle,aMes,nTotReg,n09A_15,n10A_15,aWizCum,aCumVlrs)

Local nCont1	:= 0
Local nCont2	:= 0
Local nTotaliz  := 0
Local nI        := 0

Local cRegistro := ""

	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		nScan := aScan(aWizCum,{|x| x[2]==STR0066 } )
		
		nTotReg++
		cRegistro := DACONFil ("R15A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("01", 2)//Coluna Receita
		
		
		//01.
		nCont1 		:= (((aMes[nI][2][8][2]+aMes[nI][2][51][1])-(aMes[nI][2][19][2]+aMes[nI][2][15][2])))*(0.0065)
		nCont2 		:= ((aMes[nI][2][9][2]+(aMes[nI][2][39][1]-aMes[nI][2][54][1]))-(aMes[nI][2][11][2]+aMes[nI][2][16][2]))*(0.0065)
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nCont1+nCont2, 14, 2), ".", ""), 14)
		nTotaliz	+= nCont1+nCont2
		
		//02.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (n09A_15, 14, 2), ".", ""), 14)
		nTotaliz	+= n09A_15
		
		//03.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//04.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (n10A_15, 14, 2), ".", ""), 14)
		nTotaliz	+= n10A_15
		
		//05.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//06.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//07.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//08.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//09.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nTotaliz, 14, 2), ".", ""), 14)
		
		//10.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][1]), 14, 2), ".", ""), 14)
		nTotaliz	-= Val(aCumVlrs[nScan][1])
		
		//11.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][2]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][2])
		
		//12.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][3]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][3])
		
		//13.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][4]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][4])
		
		//14.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][5]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][5])
		
		//15.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][6]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][6])
		
		//16.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][7]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][7])
		
		//17.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][8]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][8])
		
		//18.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][9]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][9])
		
		//19.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][10]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][10])
		
		//20.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][11]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][11])
		
		//21.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nTotaliz, 14, 2), ".", ""), 14)
		
		//22.
		//cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][12]), 14, 2), ".", ""), 14)
		If lPisFol .Or. lPisFolSN
		    cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][36][2]*0.01, 14, 2), ".", ""), 14)
		Else
    		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		Endif
		
		//23.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][12]), 14, 2), ".", ""), 14)
		
		//24.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][13]), 14, 2), ".", ""), 14)     
		
		//
		cRegistro	+= DACONFil (Replicate("0",164), 164)
		cRegistro	+= DACONFil ("0000000000", 10)
     
     	DACONGrava(cRegistro,nHandle)
     
     Next     
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMREG25A   บAutor  ณBeatriz Scarpa      บ Data ณ  18/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que monta o registro da ficha 25A                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MREG25A(nHandle,aMes,nTotReg,n09A_25,n10A_15,aWizCum,aCumVlrs)

Local nCont1	:= 0
Local nCont2	:= 0
Local nTotaliz  := 0
Local nI        := 0

Local cRegistro := ""

	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		nScan := aScan(aWizCum,{|x| x[2]==STR0066 } )
		
		nTotReg++
		cRegistro := DACONFil ("R25A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("01", 2)//Coluna Receita
		
		
		//01.
		nCont1 		:= (((aMes[nI][2][8][2]+aMes[nI][2][51][1])-(aMes[nI][2][19][2]+aMes[nI][2][15][2])))*(0.03)
		nCont2 		:= ((aMes[nI][2][9][2]+(aMes[nI][2][39][1]-aMes[nI][2][54][1]))-(aMes[nI][2][11][2]+aMes[nI][2][16][2]))*(0.03)
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nCont1+nCont2, 14, 2), ".", ""), 14)
		nTotaliz	+= nCont1+nCont2
		
		//02.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (n09A_25, 14, 2), ".", ""), 14)
		nTotaliz	+= n09A_25
		
		//03.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//04.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (n10A_15, 14, 2), ".", ""), 14)
		nTotaliz	+= n10A_15
		
		//05.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//06.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//07.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//08.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//09.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nTotaliz, 14, 2), ".", ""), 14)
		
		//10.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][1]), 14, 2), ".", ""), 14)
		nTotaliz	-= Val(aCumVlrs[nScan][1])
		
		//11.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][2]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][2])
		
		//12.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][3]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][3])
		
		//13.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][4]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][4])
		
		//14.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][5]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][5])
		
		//15.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][6]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][6])
		
		//16.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][7]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][7])
		
		//17.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][8]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][8])
		
		//18.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][9]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][9])
		
		//19.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][10]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][10])
		
		//20.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][11]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aCumVlrs[nScan][11])
		
		//21.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nTotaliz, 14, 2), ".", ""), 14)
		
		//22.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][12]), 14, 2), ".", ""), 14)
		
		//23.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aCumVlrs[nScan][13]), 14, 2), ".", ""), 14) 
		
		//
		cRegistro	+= DACONFil (Replicate("0",178), 178)
		cRegistro	+= DACONFil ("0000000000", 10)
     
     	DACONGrava(cRegistro,nHandle)
     
     Next     
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMREG15B   บAutor  ณLuccas Curcio       บ Data ณ  19/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que monta o registro da ficha 15B                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MREG15B(nHandle,aMes,nTotReg,n09A_15,n10A_15,aWizNCum,aNCumVlr)

Local nCont1	:= 0
Local nCont2	:= 0
Local nTotaliz  := 0
Local nI        := 0

Local cRegistro := ""

	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		nScan := aScan(aWizNCum,{|x| x[2]==STR0067 } )
		
		nTotReg++
		cRegistro := DACONFil ("R15B", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("01", 2)//Coluna Receita
		
		
		//01.
		nCont1 		:= ((aMes[nI][2][8][1]+aMes[nI][2][51][1])-(aMes[nI][2][19][1]+aMes[nI][2][15][1]))*0.0165
		nCont2 		:= ((aMes[nI][2][9][1]+aMes[nI][2][38][1])-(aMes[nI][2][11][1]+aMes[nI][2][16][1]))*(0.0165) + ;
						(((aMes[nI][2][12][1]+aMes[nI][2][51][1])-(aMes[nI][2][14][1]+aMes[nI][2][25][1])))*(0.0065) + ;
						((aMes[nI][2][13][1]+(aMes[nI][2][39][1]-aMes[nI][2][39][1]))-(aMes[nI][2][24][1]+aMes[nI][2][26][1]))*(0.0065)
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nCont1+nCont2, 14, 2), ".", ""), 14)
		nTotaliz	+= nCont1+nCont2
		
		//02.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (n09A_15, 14, 2), ".", ""), 14)
		nTotaliz	+= n09A_15
		
		//03.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//04.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (n10A_15, 14, 2), ".", ""), 14)
		nTotaliz	+= n10A_15
		
		//05.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//06.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//07.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//08.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nTotaliz, 14, 2), ".", ""), 14)
		
		
		//09.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][1]), 14, 2), ".", ""), 14)
		nTotaliz	-= Val(aNCumVlr[nScan][1])
		
		//10.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][2]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][2])
		
		//11.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][3]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][3])
		
		//12.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][4]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][4])
		
		//13.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][5]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][5])
		
		//14.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][6]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][6])
		
		//15.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][7]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][7])
		
		//16.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][8]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][8])
		
		//17.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nTotaliz, 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][9])
		
		//18.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][9]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][10])
		
		//19.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][10]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][11])
		
		//20.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][11]), 14, 2), ".", ""), 14)
		
		//21.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][12]), 14, 2), ".", ""), 14)
		
		//22.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][13]), 14, 2), ".", ""), 14)
		
		//23.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][14]), 14, 2), ".", ""), 14)
		
		//24.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][15]), 14, 2), ".", ""), 14)
		
		//25.                                                               
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][16]), 14, 2), ".", ""), 14)
		
		//26.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][17]), 14, 2), ".", ""), 14)
		
		//27.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][18]), 14, 2), ".", ""), 14)
		
		//28.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][19]), 14, 2), ".", ""), 14)
		
		//29.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nTotaliz, 14, 2), ".", ""), 14)
		
		//30.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][20]), 14, 2), ".", ""), 14)
		
		//31.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][21]), 14, 2), ".", ""), 14)
		
		//32.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][22]), 14, 2), ".", ""), 14)
		
		//
		cRegistro	+= DACONFil (Replicate("0",52), 52)
		cRegistro	+= DACONFil ("0000000000", 10)
     
     	DACONGrava(cRegistro,nHandle)
     
     Next     
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMREG25B   บAutor  ณBeatriz Scarpa      บ Data ณ  18/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que monta o registro da ficha 25B                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MREG25B(nHandle,aMes,nTotReg,n09A_25,n10A_25,aWizNCum,aNCumVlr)

Local nCont1	:= 0
Local nCont2	:= 0
Local nTotaliz  := 0
Local nI        := 0

Local cRegistro := ""

	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		nScan := aScan(aWizNCum,{|x| x[2]==STR0068 } )
		
		nTotReg++
		cRegistro := DACONFil ("R25B", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("01", 2)//Coluna Receita
		
		
		//01.
		nCont1 		:= ((aMes[nI][2][8][1]+aMes[nI][2][51][1])-(aMes[nI][2][19][1]+aMes[nI][2][15][1]))*0.076
		nCont2 		:= ((aMes[nI][2][9][1]+aMes[nI][2][38][1])-(aMes[nI][2][11][1]+aMes[nI][2][16][1]))*(0.076) + ;
						(((aMes[nI][2][12][1]+aMes[nI][2][51][1])-(aMes[nI][2][14][1]+aMes[nI][2][25][1])))*(0.076) + ;
						((aMes[nI][2][13][1]+(aMes[nI][2][39][1]-aMes[nI][2][54][1]))-(aMes[nI][2][24][1]+aMes[nI][2][26][1]))*(0.076)
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nCont1+nCont2, 14, 2), ".", ""), 14)
		nTotaliz	+= nCont1+nCont2
		
		//02.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (n09A_25, 14, 2), ".", ""), 14)
		nTotaliz	+= n09A_25
		
		//03.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//04.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (n10A_25, 14, 2), ".", ""), 14)
		nTotaliz	+= n10A_25
		
		//05.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//06.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//07.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//08.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nTotaliz, 14, 2), ".", ""), 14)
		
		
		//09.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][1]), 14, 2), ".", ""), 14)
		nTotaliz	-= Val(aNCumVlr[nScan][1])
		
		//10.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][2]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][2])
		
		//11.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][3]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][3])
		
		//12.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][4]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][4])
		
		//13.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][5]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][5])
		
		//14.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][6]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][6])
		
		//15.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][7]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][7])
		
		//16.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][8]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][8])
		
		//17.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nTotaliz, 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][9])
		
		//18.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][9]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][10])
		
		//19.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][10]), 14, 2), ".", ""), 14)
		nTotaliz    -= Val(aNCumVlr[nScan][11])
		
		//20.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][11]), 14, 2), ".", ""), 14)
		
		//21.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][12]), 14, 2), ".", ""), 14)
		
		//22.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][13]), 14, 2), ".", ""), 14)
		
		//23.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][14]), 14, 2), ".", ""), 14)
		
		//24.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][15]), 14, 2), ".", ""), 14)
		
		//25.                                                               
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][16]), 14, 2), ".", ""), 14)
		
		//26.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][17]), 14, 2), ".", ""), 14)
		
		//27.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][18]), 14, 2), ".", ""), 14)
		
		//28.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][19]), 14, 2), ".", ""), 14)
		
		//29.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (nTotaliz, 14, 2), ".", ""), 14)
		
		//30.
  		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][20]), 14, 2), ".", ""), 14)
		
		//31.
		cRegistro	+= DACONFil ("0"+StrTran (StrZero (Val(aNCumVlr[nScan][21]), 14, 2), ".", ""), 14)
		
		//
		cRegistro	+= DACONFil (Replicate("0",66), 66)
		cRegistro	+= DACONFil ("0000000000", 10)
     
     	DACONGrava(cRegistro,nHandle)
     
     Next     
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG16Aณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 06A                 บฑฑ
ฑฑบ- Receita Tributada Mercado Interno 							         บฑฑ
ฑฑบ- Receita de Exporta็ใo             							         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG16A(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG16A(nHandle,aMes,nTotReg,nVAgrDes,aMercado)
Local nI := 0
Local cRegistro   := ""
Local nPercInt    := 0
Local nPercExt    := 0
Local nTotVlMI    := 0
Local nTotVlEX    := 0
Local nAjusMI     := 0
Local nToCreMI    := 0
Local nAjusEX     := 0
Local nToCreEX    := 0
Local nAjusNT     := 0
Local nToCreNT    := 0
Default nVAgrDes  := 0

//Varrer o array por m๊s
For nI:=1 To Len(aMes)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณApuracao - Regime Nao Cumulativo  - 16A - Aquisi็๕es no Mercado Interno ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//Nใo se aplica o percentual de proporcao nas notas fiscais devolvidas(aMes[nI][2][7][1] / aMes[nI][2][7][2] / aMes[nI][2][41][1]
	nTotVlMI :=0
	nTotVlMI += aMes[nI][2][3][1]+aMes[nI][2][4][1]+aMes[nI][2][6][1]+aMes[nI][2][5][1]+aMes[nI][2][20][1]+aMes[nI][2][21][1]+aMes[nI][2][22][1]+aMes[nI][2][23][1]+aMes[1][2][40][1]+ aMes[1][2][49][1] + aMercado[02][01]
	nTotVlEX :=0	
	nTotVlEX += aMes[nI][2][3][2]+aMes[nI][2][4][2]+aMes[nI][2][6][2]+aMes[nI][2][5][2]+aMes[nI][2][20][2]+aMes[nI][2][21][2]+aMes[nI][2][22][2]+aMes[nI][2][23][2]+aMes[1][2][37][1]



	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCalcula o percentual em relacao ao total faturado de vendas ao mercadoณ
	//ณinterno e vendas ao mercado externo.                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If aMes[nI][2][17][1] <> 0 .Or. aMes[nI][2][18][1] <> 0
		nPercInt := aMes[nI][2][17][1] / (aMes[nI][2][17][1] + aMes[nI][2][18][1])
		nPercExt := aMes[nI][2][18][1] / (aMes[nI][2][17][1] + aMes[nI][2][18][1])
		nPercNTr := aMes[nI][2][36][1] / (aMes[nI][2][17][1] + aMes[nI][2][18][1] + aMes[nI][2][36][1])
	Else                                  
       	nPercInt := 1
       	nPercExt := 0
       	nPercNTr := 0
	Endif
	

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColuna Receita Tributada Mercado Interno	 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nTotReg++
	cRegistro := DACONFil ("R16A", 4)
	cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
	cRegistro += DACONFil ("01", 2)//Coluna
	
    //01.Bens para Revendas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][3][1]+aMes[nI][2][3][2])*nPercInt), 14, 2), ".", ""), 14)

    //02.Bens Utilizados como Insumos
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][4][1]+aMes[nI][2][4][2])*nPercInt), 14, 2), ".", ""), 14)

    //03.Servicos Utilizados como Insumos
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][6][1]+aMes[nI][2][6][2])*nPercInt), 14, 2), ".", ""), 14)

    //04.Despesas de Energia Eletrica
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][5][1]+aMes[nI][2][5][2])*nPercInt), 14, 2), ".", ""), 14)

    //05.Despesa de Alugueis de Predios Locados de Pessoas Juridicas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][20][1]+aMes[nI][2][20][2])*nPercInt + aMercado[02][01]), 14, 2), ".", ""), 14)

    //06.Despesas de Alugueis de Maq./Equip. Locados de Pessoas Juridicas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][21][1]+aMes[nI][2][21][2])*nPercInt + aMercado[03][01]), 14, 2), ".", ""), 14)


    //07.Despesas de Armazenagem e Frete na Operacao de Venda
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][23][1]+aMes[nI][2][23][2])*nPercInt), 14, 2), ".", ""), 14)
    


	//08.Despesas de Contraprestacoes de Arrendamento Mercantil
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//09.Sobre Bens do Ativo Imobilizado(Com Base nos Encargos de Deprecia็ใo)
	cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][49][1]*nPercInt, 14, 2), ".", ""), 14)
	

	//10.Sobre Bens do Ativo Imobilizado(Com Base no Valor de Aquisi็ใo)
	cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][40][1]*nPercInt), 14, 2), ".", ""), 14)
	
	//11.Encargos de Amortiza็ใo de Edifica็๕es e Benfeitorias
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
    //12.Devolucoes de Vendas Sujeitas a Aliquota de 1,65%/7,6% (Proc.Automatico)
    cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][7][1]), 14, 2), ".", ""), 14)

    //13.Outras Operacoes com Direito a Credito
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][22][1]+aMes[nI][2][22][2])*nPercInt), 14, 2), ".", ""), 14)
    
    //14.BASE DE CALCULO DOS CREDITOS
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((nTotVlMI+nVAgrDes)*nPercInt)+aMes[nI][2][7][1], 14, 2), ".", ""), 14)
    
    //15.Creditos a Descontar"
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((((nTotVlMI+nVAgrDes)*nPercInt)+aMes[nI][2][7][1])*(0.076)), 14, 2), ".", ""), 14)
  
    //16.Creditos Calculados a Aliquotas diferenciadas  - Pis / Cofins   
	cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][2][1]*nPercInt, 14, 2), ".", ""), 14)// Aliquota diferenciada  Pis

	//17.Creditos Calculados por Unidade de Produto
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//18.Cr้ditos da Atividade de Transporte de Cargas - Subcontr.Servi็os
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//19.Credito Presumido Relativo a Estoque de Abertura
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//20.Creditos da Atividade Imobiliaria
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//21.Outros Cr้ditos a Descontar
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//22.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)

	nAjusMI	:= ((aMes[nI][2][10][1]+aMes[nI][2][21][2])*nPercInt)*(0.076)
	nToCreMI := ((((nTotVlMI*nPercInt)+aMes[nI][2][7][1])*(0.076))+(aMes[nI][2][2][1]))-nAjusMI

	//23.(-)Ajustes Negativos de Creditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (nAjusMI, 14, 2), ".", ""), 14)
		
	//"24.TOTAL DE CREDITOS APURADOS APOS AJUSTES"
	cRegistro+= DACONFil ("0"+StrTran (StrZero (nToCreMI, 14, 2), ".", ""), 14)
	
	//25.Calculados a Alํquota de 0,9900%
	cRegistro+= DACONFil ("0"+StrTran (StrZero ((((aMes[nI][2][52][1]+aMes[nI][2][52][2])*nPercInt)*0.0456), 14, 2), ".", ""), 14)

	//26.Calculados a Alํquota de 0,5775%
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//27.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//28.(-)Ajustes Negativos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//29.TOTAL DE CRษDITOS PRESUMIDOS - ATIVIDADES AGROINDUSTRIAIS, APำS AJUSTES
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//30.Cr้ditos Apurados
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//31.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//32.(-)Ajustes Negativos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//33.TOTAL DE CREDITOS DECORRENTES DA AQUISICAO DE EMBALAGENS PARA REVENDA, APOS AJUSTES
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
	cRegistro += DACONFil ("00000000000000000000000000000000000000", 38)//Reservado
	cRegistro += DACONFil ("0000000000", 10)//Reservado
	
	DACONGrava(cRegistro,nHandle)
	
   
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColuna Nใo Tributada Mercado Interno ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nTotReg++
	cRegistro := DACONFil ("R16A", 4)
	cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
	cRegistro += DACONFil ("02", 2)//Coluna
	
    //01.Bens para Revendas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][3][1]+aMes[nI][2][3][2])*nPercNTr), 14, 2), ".", ""), 14)

    //02.Bens Utilizados como Insumos
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][4][1]+aMes[nI][2][4][2])*nPercNTr), 14, 2), ".", ""), 14)

    //03.Servicos Utilizados como Insumos
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][6][1]+aMes[nI][2][6][2])*nPercNTr), 14, 2), ".", ""), 14)

    //04.Despesas de Energia Eletrica
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][5][1]+aMes[nI][2][5][2])*nPercNTr), 14, 2), ".", ""), 14)

    //05.Despesa de Alugueis de Predios Locados de Pessoas Juridicas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][20][1]+aMes[nI][2][20][2])*nPercNTr), 14, 2), ".", ""), 14)

    //06.Despesas de Alugueis de Maq./Equip. Locados de Pessoas Juridicas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][21][1]+aMes[nI][2][21][2])*nPercNTr), 14, 2), ".", ""), 14)

    //07.Despesas de Armazenagem e Frete na Operacao de Venda
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][23][1]+aMes[nI][2][23][2])*nPercNTr), 14, 2), ".", ""), 14)
    


	//08.Despesas de Contraprestacoes de Arrendamento Mercantil
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//09.Sobre Bens do Ativo Imobilizado(Com Base nos Encargos de Deprecia็ใo)
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	

	//10.Sobre Bens do Ativo Imobilizado(Com Base no Valor de Aquisi็ใo)
	cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][40][1]*nPercNTr), 14, 2), ".", ""), 14)
	
	//11.Encargos de Amortiza็ใo de Edifica็๕es e Benfeitorias
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
    //12.Devolucoes de Vendas Sujeitas a Aliquota de 1,65%/7,6% (Proc.Automatico)
    cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][50][1]), 14, 2), ".", ""), 14)

    //13.Outras Operacoes com Direito a Credito
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][22][1]+aMes[nI][2][22][2])*nPercNTr), 14, 2), ".", ""), 14)
    
    //14.BASE DE CALCULO DOS CREDITOS
    cRegistro+= DACONFil ("0"+StrTran (StrZero ((nTotVlMI*nPercNTr)+aMes[nI][2][50][1], 14, 2), ".", ""), 14)
    
    //15.Creditos a Descontar"
    cRegistro+= DACONFil ("0"+StrTran (StrZero ((((nTotVlMI*nPercNTr)+aMes[nI][2][50][1])*(0.076)), 14, 2), ".", ""), 14)
  
    //16.Creditos Calculados a Aliquotas diferenciadas  - Pis / Cofins   
	cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][2][1]*nPercNTr, 14, 2), ".", ""), 14)// Aliquota diferenciada  Pis

	//17.Creditos Calculados por Unidade de Produto
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//18.Cr้ditos da Atividade de Transporte de Cargas - Subcontr.Servi็os
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//19.Credito Presumido Relativo a Estoque de Abertura
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//20.Creditos da Atividade Imobiliaria
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//21.Outros Cr้ditos a Descontar
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//22.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)

	nAjusNT := ((aMes[nI][2][10][1]+aMes[nI][2][21][2])*nPercNTr)*(0.0165)
	nToCreNT := (((((nTotVlMI)*nPercNTr)+aMes[nI][2][50][1])*(0.0165))+(aMes[nI][2][1][1]))-nAjusNT

	//23.(-)Ajustes Negativos de Creditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (nAjusNT, 14, 2), ".", ""), 14)
		
	//"24.TOTAL DE CREDITOS APURADOS APOS AJUSTES"
	cRegistro+= DACONFil ("0"+StrTran (StrZero (nToCreNT, 14, 2), ".", ""), 14)
	
	//25.Calculados a Alํquota de 0,9900%
	cRegistro+= DACONFil ("0"+StrTran (StrZero ((((aMes[nI][2][52][1]+aMes[nI][2][52][2])*nPercNTr)*0.0456), 14, 2), ".", ""), 14)

	//26.Calculados a Alํquota de 0,5775%
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//27.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//28.(-)Ajustes Negativos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//29.TOTAL DE CRษDITOS PRESUMIDOS - ATIVIDADES AGROINDUSTRIAIS, APำS AJUSTES
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//30.Cr้ditos Apurados
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//31.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//32.(-)Ajustes Negativos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//33.TOTAL DE CREDITOS DECORRENTES DA AQUISICAO DE EMBALAGENS PARA REVENDA, APOS AJUSTES
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
	cRegistro += DACONFil ("00000000000000000000000000000000000000", 38)//Reservado
	cRegistro += DACONFil ("0000000000", 10)//Reservado
	
	DACONGrava(cRegistro,nHandle)	
	
	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColuna Receita de Exporta็ใo	 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nTotReg++
	cRegistro := DACONFil ("R16A", 4)
	cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
	cRegistro += DACONFil ("03", 2)//Coluna
	
    //01.Bens para Revendas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][3][1]+aMes[nI][2][3][2])*nPercExt), 14, 2), ".", ""), 14)

    //02.Bens Utilizados como Insumos
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][4][1]+aMes[nI][2][4][2])*nPercExt), 14, 2), ".", ""), 14)

    //03.Servicos Utilizados como Insumos
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][6][1]+aMes[nI][2][6][2])*nPercExt), 14, 2), ".", ""), 14)

    //04.Despesas de Energia Eletrica
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][5][1]+aMes[nI][2][5][2])*nPercExt), 14, 2), ".", ""), 14)

    //05.Despesa de Alugueis de Predios Locados de Pessoas Juridicas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][20][1]+aMes[nI][2][20][2])*nPercExt), 14, 2), ".", ""), 14)

    //06.Despesas de Alugueis de Maq./Equip. Locados de Pessoas Juridicas
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][21][1]+aMes[nI][2][21][2])*nPercExt), 14, 2), ".", ""), 14)

    //07.Despesas de Armazenagem e Frete na Operacao de Venda
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][23][1]+aMes[nI][2][23][2])*nPercExt), 14, 2), ".", ""), 14)
    


	//08.Despesas de Contraprestacoes de Arrendamento Mercantil
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//09.Sobre Bens do Ativo Imobilizado(Com Base nos Encargos de Deprecia็ใo)
	cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][49][1]*nPercExt, 14, 2), ".", ""), 14)
	

	//10.Sobre Bens do Ativo Imobilizado(Com Base no Valor de Aquisi็ใo)
	cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][37][1]*nPercExt), 14, 2), ".", ""), 14)
	
	//11.Encargos de Amortiza็ใo de Edifica็๕es e Benfeitorias
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
    //12.Devolucoes de Vendas Sujeitas a Aliquota de 1,65%/7,6% (Proc.Automatico)
    cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][7][2]), 14, 2), ".", ""), 14)

    //13.Outras Operacoes com Direito a Credito
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][22][1]+aMes[nI][2][22][2])*nPercExt), 14, 2), ".", ""), 14)
    
    //14.BASE DE CALCULO DOS CREDITOS
    cRegistro+= DACONFil ("0"+StrTran (StrZero (((nTotVlEX*nPercExt)+aMes[nI][2][7][2]), 14, 2), ".", ""), 14)
    
    //15.Creditos a Descontar"
    cRegistro+= DACONFil ("0"+StrTran (StrZero ((((nTotVlEX*nPercExt)+aMes[nI][2][7][2])*(0.076)), 14, 2), ".", ""), 14)
  
    //16.Creditos Calculados a Aliquotas diferenciadas  - Pis / Cofins   
	cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][2][2]*nPercExt, 14, 2), ".", ""), 14)// Aliquota diferenciada  Pis

	//17.Creditos Calculados por Unidade de Produto
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//18.Cr้ditos da Atividade de Transporte de Cargas - Subcontr.Servi็os
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//19.Credito Presumido Relativo a Estoque de Abertura
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//20.Creditos da Atividade Imobiliaria
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//21.Outros Cr้ditos a Descontar
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//22.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)

	nAjusEX	:= ((aMes[nI][2][10][1]+aMes[nI][2][21][2])*nPercExt)*(0.076)
	nToCreEX := ((((nTotVlEX*nPercExt)+aMes[nI][2][7][2])*(0.076))+(aMes[nI][2][2][2]))-nAjusEX
	

	//23.(-)Ajustes Negativos de Creditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (nAjusEX, 14, 2), ".", ""), 14)
		
	//"24.TOTAL DE CREDITOS APURADOS APOS AJUSTES"
	cRegistro+= DACONFil ("0"+StrTran (StrZero (nToCreEX, 14, 2), ".", ""), 14)
	
	//25.Calculados a Alํquota de 0,9900%
	cRegistro+= DACONFil ("0"+StrTran (StrZero ((((aMes[nI][2][52][1]+aMes[nI][2][52][2])*nPercExt)*0.0456), 14, 2), ".", ""), 14)
	
	//26.Calculados a Alํquota de 0,5775%
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//27.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//28.(-)Ajustes Negativos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//29.TOTAL DE CRษDITOS PRESUMIDOS - ATIVIDADES AGROINDUSTRIAIS, APำS AJUSTES
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//30.Cr้ditos Apurados
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	//31.Ajustes Positivos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//32.(-)Ajustes Negativos de Cr้ditos
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
	//33.TOTAL DE CREDITOS DECORRENTES DA AQUISICAO DE EMBALAGENS PARA REVENDA, APOS AJUSTES
	cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
	cRegistro += DACONFil ("00000000000000000000000000000000000000", 38)//Reservado
	cRegistro += DACONFil ("0000000000", 10)//Reservado
	
	DACONGrava(cRegistro,nHandle)
	
Next

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG16Bณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 16B colunas:        บฑฑ
ฑฑบ- Receita Tributada Mercado Interno 							         บฑฑ
ฑฑบ- Receita de Exporta็ใo             							         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG16B(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG16B(nHandle,aMes,nTotReg)
Local nI := 0
Local cRegistro   := ""
Local nPercInt    := 0
Local nPercExt    := 0
Local nTotVlMI    := 0
Local nAjusMI     := 0
Local nToCreMI    := 0
Local nAjusEX     := 0
Local nToCreEX    := 0

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIMPORTACAO - REGIME NAO CUMULATIVO - 06B	Importa็ใo  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If mv_par09 == 2
	
	
		//Varrer o array por m๊s
		For nI:=1 To Len(aMes)
	
			nTotVlMI :=0
			nTotVlMI += aMes[nI][3][3][1]+aMes[nI][3][4][1]+aMes[nI][3][6][1]+aMes[nI][3][5][1]+aMes[nI][3][20][1]+aMes[nI][3][22][1]+aMes[nI][2][40][1]+aMes[nI][2][49][1]
		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCalcula o percentual em relacao ao total faturado de vendas ao mercadoณ
			//ณinterno e vendas ao mercado externo.                                  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If aMes[nI][2][17][1] <> 0 .Or. aMes[nI][2][18][1] <> 0
				nPercInt := aMes[nI][2][17][1] / (aMes[nI][2][17][1] + aMes[nI][2][18][1])
				nPercExt := aMes[nI][2][18][1] / (aMes[nI][2][17][1] + aMes[nI][2][18][1])
			Else
		       	nPercInt := 1
		       	nPercExt := 0
			Endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณColuna Receita Tributada Mercado Interno	 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nTotReg++
			cRegistro := DACONFil ("R16B", 4)
			cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
			cRegistro += DACONFil ("01", 2)//Coluna
			
			// "01.Bens para Revenda"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][3][1]*nPercInt, 14, 2), ".", ""), 14)
			
			// "02.Bens Utilizados como Insumos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][4][1]*nPercInt, 14, 2), ".", ""), 14)
			
			// "03.Servicos Utilizados como Insumos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][6][1]*nPercInt, 14, 2), ".", ""), 14)
			
			//"04.Despesas de Energia Eletrica"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][5][1]*nPercInt, 14, 2), ".", ""), 14)
			
			//"05.Despesas de Alugueis de Predios"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][20][1]*nPercInt, 14, 2), ".", ""), 14)		
			
			//"06.Sobre Bens do Ativo Imobilizado(Com Base nos Encargos de Deprecia็ใo)"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][49][1]*nPercInt, 14, 2), ".", ""), 14)
			
			 //"07.Sobre Bens do Ativo Imobilizado(Com Base no Valor de Aquisi็ใo)"
	 		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][40][1]*nPercInt, 14, 2), ".", ""), 14)
			 
			//"08.Outras Operacoes com Direito a Credito"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][22][1]*nPercInt, 14, 2), ".", ""), 14)		
			
			//"09.BASE DE CALCULO DOS CREDITOS"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nTotVlMI*nPercInt, 14, 2), ".", ""), 14)
			
			//"10.Creditos a Descontar"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (((nTotVlMI*nPercInt)*(0.076)), 14, 2), ".", ""), 14)
			
			// "APURACAO DE OUTROS CREDITOS"
			
			//"11.Creditos Calculados a Aliquotas Diferenciadas"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][2][1]*nPercInt, 14, 2), ".", ""), 14)			
				
			//"12.Creditos Calculados por Unidade de Medida de Produto"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"13.Credito presumido Relat. Estoque de Abertura - Alcool"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"14.Creditos da Atividade Imobiliแria"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"15.Outros Creditos a Descontar"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"16.Ajustes Positivos de Creditos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
			nAjusMI	:= ((aMes[nI][3][10][1])*nPercInt)*(0.076)
			nToCreMI := ((((nTotVlMI)*nPercInt)*(0.076))+(aMes[nI][3][2][1]))-nAjusMI
			
			//"17.(-)Ajustes Negativos de Creditos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nAjusMI, 14, 2), ".", ""), 14)
			
			//"18.TOTAL DE CREDITOS APURADOS APOS AJUSTES"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nToCreMI, 14, 2), ".", ""), 14)
			
			cRegistro += DACONFil (Replicate("0",248), 248)//Reservado
			cRegistro += DACONFil ("0000000000", 10)//Reservado
			
			DACONGrava(cRegistro,nHandle)
			
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณColuna Receita de Exporta็ใo	 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nTotReg++
			cRegistro := DACONFil ("R16B", 4)
			cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
			cRegistro += DACONFil ("03", 2)//Coluna
			
			// "01.Bens para Revenda"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][3][1]*nPercExt, 14, 2), ".", ""), 14)
			
			// "02.Bens Utilizados como Insumos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][4][1]*nPercExt, 14, 2), ".", ""), 14)
			
			// "03.Servicos Utilizados como Insumos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][6][1]*nPercExt, 14, 2), ".", ""), 14)
			
			//"04.Despesas de Energia Eletrica"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][5][1]*nPercExt, 14, 2), ".", ""), 14)
			
			//"05.Despesas de Alugueis de Predios"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][20][1]*nPercExt, 14, 2), ".", ""), 14)		
			
			//"06.Sobre Bens do Ativo Imobilizado(Com Base nos Encargos de Deprecia็ใo)"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][49][1]*nPercExt, 14, 2), ".", ""), 14)
			
			 //"07.Sobre Bens do Ativo Imobilizado(Com Base no Valor de Aquisi็ใo)"
	 		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][37][1]*nPercExt, 14, 2), ".", ""), 14)
			 
			//"08.Outras Operacoes com Direito a Credito"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][22][1]*nPercExt, 14, 2), ".", ""), 14)		
			
			//"09.BASE DE CALCULO DOS CREDITOS"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nTotVlMI*nPercExt, 14, 2), ".", ""), 14)
			
			//"10.Creditos a Descontar"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (((nTotVlMI*nPercExt)*(0.076)), 14, 2), ".", ""), 14)
			
			// "APURACAO DE OUTROS CREDITOS"
			
			//"11.Creditos Calculados a Aliquotas Diferenciadas"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][3][2][1]*nPercExt, 14, 2), ".", ""), 14)			
				
			//"12.Creditos Calculados por Unidade de Medida de Produto"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"13.Credito presumido Relat. Estoque de Abertura - Alcool"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"14.Creditos da Atividade Imobiliแria"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"15.Outros Creditos a Descontar"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			
			//"16.Ajustes Positivos de Creditos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
	
			nAjusEX	:= ((aMes[nI][3][10][1])*nPercExt)*(0.076)
			nToCreEX := ((((nTotVlMI)*nPercExt)*(0.076))+(aMes[nI][3][2][1]))-nAjusEX
			
			//"17.(-)Ajustes Negativos de Creditos"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nAjusEX, 14, 2), ".", ""), 14)
			
			//"18.TOTAL DE CREDITOS APURADOS APOS AJUSTES"
			cRegistro+= DACONFil ("0"+StrTran (StrZero (nToCreEX, 14, 2), ".", ""), 14)
			
			cRegistro += DACONFil (Replicate("0",248), 248)//Reservado
			cRegistro += DACONFil ("0000000000", 10)//Reservado
			
			DACONGrava(cRegistro,nHandle)
		 
		Next
	EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG17Aณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 07A colunas:        บฑฑ
ฑฑบ- Receita Tributada Mercado Interno 							         บฑฑ
ฑฑบ- Receita de Exporta็ใo             							         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG17A(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG17A(nHandle,aMes,nTotReg)
Local nI := 0
Local cRegistro   := ""


	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFicha 07A - Calculo Pis/pasep - Regime Nao Cumulativo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Receita  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R17A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("01", 2)//Coluna Receita
		
		
		//Receita de Vendas
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][8][1]+aMes[nI][2][51][1], 14, 2), ".", ""), 14)
		
		//Demais Receitas --Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][9][1]+aMes[nI][2][38][1], 14, 2), ".", ""), 14)
		
		//Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 7,6%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"04.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][29][1], 14, 2), ".", ""), 14)
		
		//"05.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][30][1]+aMes[nI][2][42][1], 14, 2), ".", ""), 14)
		
		//"06.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][31][1]+aMes[nI][2][43][1], 14, 2), ".", ""), 14)
		
		//"07.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][27][1]+aMes[nI][2][44][1], 14, 2), ".", ""), 14)	
		
		//"08.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][32][1]+aMes[nI][2][45][1], 14, 2), ".", ""), 14)	
		
		//"09.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][33][1]+aMes[nI][2][46][1], 14, 2), ".", ""), 14)	
		
		//"10.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][34][1]+aMes[nI][2][47][1], 14, 2), ".", ""), 14)	
		
		//"11.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][35][1]+aMes[nI][2][48][1], 14, 2), ".", ""), 14)

			
		cRegistro += DACONFil (Replicate("0",346), 346)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado                       
		DACONGrava(cRegistro,nHandle)
		             
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Base de Cแlculo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R17A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("02", 2)//Coluna
		
		
		//Receita de Vendas
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][8][1]+aMes[nI][2][51][1]-(aMes[nI][2][19][1]+aMes[nI][2][15][1]), 14, 2), ".", ""), 14)
		
		//Demais Receitas --Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][9][1]+aMes[nI][2][38][1])-aMes[nI][2][38][4], 14, 2), ".", ""), 14)
		
		//Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 7,6%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"04.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"05.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"06.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"07.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"08.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"09.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"10.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"11.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
				
		cRegistro += DACONFil (Replicate("0",346), 346)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado    
		DACONGrava(cRegistro,nHandle)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Contribui็ใo   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R17A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("03", 2)//Coluna
		
		
		//Receita de Vendas
		cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][8][1]+aMes[nI][2][51][1])-(aMes[nI][2][19][1]+aMes[nI][2][15][1]))*0.076, 14, 2), ".", ""), 14)
		
		//Demais Receitas --Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (((aMes[nI][2][9][1]+aMes[nI][2][38][1]) - (aMes[nI][2][11][1]+aMes[nI][2][16][1]))*0.076, 14, 2), ".", ""), 14)
		
		//Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 7,6%
		cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][8][1]-(aMes[nI][2][19][1]+aMes[nI][2][15][1]))*0.076, 14, 2), ".", ""), 14)
		
		//"04.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"05.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"06.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"07.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"08.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"09.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"10.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"11.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
			
		cRegistro += DACONFil (Replicate("0",346), 346)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado	
		DACONGrava(cRegistro,nHandle)
		
	Next
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG17Bณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 07A colunas:        บฑฑ
ฑฑบ- Receita Tributada Mercado Interno 							         บฑฑ
ฑฑบ- Receita de Exporta็ใo             							         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG17B(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG17B(nHandle,aMes,nTotReg)
Local nI := 0
Local cRegistro   := ""
Local nCont1      :=0
Local nCont2      :=0

	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFicha 17B - Calculo Pis/Pasep - Regime Nao Cumulativo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Receita  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R17B", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("01", 2)//Coluna Receita
		
		
		//Receita de Vendas
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][8][1]+aMes[nI][2][51][1], 14, 2), ".", ""), 14)
		
		//Demais Receitas --Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][9][1]+aMes[nI][2][38][1], 14, 2), ".", ""), 14)
		
		//Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 7,6%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)

		
		//04.receita de vendas de bens e servi็os - alํq. 0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][12][1]+aMes[nI][2][51][4], 14, 2), ".", ""), 14)
		
		//05.demais receitas - alํq. 0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][13][1]+aMes[nI][2][39][1], 14, 2), ".", ""), 14)
		
		//06.receita tributada no regime de substitui็ใo tributแria - alํq.0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//07.total da contribui็ใo para o pis/pasep apurada a alํquota de 0,03%		
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		
		//"08.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][29][1]+aMes[nI][2][41][1], 14, 2), ".", ""), 14)
		
		//"09.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][30][1]+aMes[nI][2][42][1], 14, 2), ".", ""), 14)
		
		//"10.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][31][1]+aMes[nI][2][43][1], 14, 2), ".", ""), 14)
		
		//"11.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][27][1]+aMes[nI][2][44][1], 14, 2), ".", ""), 14)	
		
		//"12.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][32][1]+aMes[nI][2][45][1], 14, 2), ".", ""), 14)	
		
		//"13.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][33][1]+aMes[nI][2][46][1], 14, 2), ".", ""), 14)	
		
		//"14.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][34][1]+aMes[nI][2][47][1], 14, 2), ".", ""), 14)	
		
		//"15.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][35][1]+aMes[nI][2][48][1], 14, 2), ".", ""), 14)
		
				
		cRegistro += DACONFil (Replicate("0",290), 290)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado                       
		DACONGrava(cRegistro,nHandle)
		             
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Base de Cแlculo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R17B", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("02", 2)//Coluna
		
		
		//Receita de Vendas
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][8][1]-(aMes[nI][2][19][1]+aMes[nI][2][15][1]), 14, 2), ".", ""), 14)
		
		//Demais Receitas --Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][9][1]+aMes[nI][2][38][1], 14, 2), ".", ""), 14)
		
		//Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 7,6%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//04.receita de vendas de bens e servi็os - alํq. 0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][12][1]-(aMes[nI][2][14][1]+aMes[nI][2][51][4]), 14, 2), ".", ""), 14) 
		
		//05.demais receitas - alํq. 0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][13][1]+aMes[nI][2][39][1], 14, 2), ".", ""), 14)
		
		//06.receita tributada no regime de substitui็ใo tributแria - alํq.0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//07.total da contribui็ใo para o pis/pasep apurada a alํquota de 0,03%		
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"08.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"09.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"10.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"11.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"12.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"13.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"14.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"15.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
			
		cRegistro += DACONFil (Replicate("0",290), 290)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado    
		DACONGrava(cRegistro,nHandle)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Contribui็ใo   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R17B", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("03", 2)//Coluna

		nCont1 := (((aMes[nI][2][8][1]+aMes[nI][2][51][1])-(aMes[nI][2][19][1]+aMes[nI][2][15][1])))*(0.076)
		nCont2 := ((aMes[nI][2][9][1]+aMes[nI][2][38][1])-(aMes[nI][2][11][1]+aMes[nI][2][16][1]))*(0.076)
		
		//Receita de Vendas
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont1, 14, 2), ".", ""), 14)
		
		//Demais Receitas --Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont2, 14, 2), ".", ""), 14)
		
		//Total da Contribuicao para o PIS/PASEP apurada แ aliquota de 7,6%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont1+nCont2, 14, 2), ".", ""), 14)
		

		nCont1 := (((aMes[nI][2][12][1]+aMes[nI][2][51][1])-(aMes[nI][2][14][1]+aMes[nI][2][25][1])))*(0.03)
		nCont2 := ((aMes[nI][2][13][1]+aMes[nI][2][39][1])-(aMes[nI][2][24][1]+aMes[nI][2][26][1]))*(0.03)
		
		//04.receita de vendas de bens e servi็os - alํq. 0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont1, 14, 2), ".", ""), 14)
		
		//05.demais receitas - alํq. 0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont2, 14, 2), ".", ""), 14)
		
		//06.receita tributada no regime de substitui็ใo tributแria - alํq.0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//07.total da contribui็ใo para o pis/pasep apurada a alํquota de 0,03%		
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont1+nCont2, 14, 2), ".", ""), 14)
		
		
		//"08.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"09.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"10.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"11.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"12.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"13.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"14.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"15.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
				
		cRegistro += DACONFil (Replicate("0",290), 290)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado	
		DACONGrava(cRegistro,nHandle)
		
	Next

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG18Aณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 18A colunas:        บฑฑ
ฑฑบ- Receita Tributada Mercado Interno 							         บฑฑ
ฑฑบ- Receita de Exporta็ใo             							         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG18A(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG18A(nHandle,aMes,nTotReg)
Local nI := 0
Local nCont1      := 0
Local nCont2      := 0
Local cRegistro   := ""


	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFicha 18A - Calculo Cofins - Regime Cumulativo       ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Receita  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R18A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("01", 2)//Coluna Receita
				
		//01.Receita de Vendas de Bens e Servi็os - Aliquota 0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][8][2]+aMes[nI][2][51][1], 14, 2), ".", ""), 14)
		
		//02.Demais Receitas - - Aliquota 0,03% -Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][9][2]+aMes[nI][2][39][1], 14, 2), ".", ""), 14)
		
		//03.receita tributada no regime de substitui็ใo tributแria - alํq.0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//04.Total da Cofins apurada แ aliquota de 0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"05.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][29][2]+aMes[nI][2][41][1], 14, 2), ".", ""), 14)
		
		//"06.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][30][2]+aMes[nI][2][42][1], 14, 2), ".", ""), 14)
		
		//"07.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][31][2]+aMes[nI][2][43][1], 14, 2), ".", ""), 14)
		
		//"08.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][27][2]+aMes[nI][2][44][1], 14, 2), ".", ""), 14)	
		
		//"09.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][32][2]+aMes[nI][2][45][1], 14, 2), ".", ""), 14)	
		
		//"10.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][33][2]+aMes[nI][2][46][1], 14, 2), ".", ""), 14)	
		
		//"11.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][34][2]+aMes[nI][2][47][1], 14, 2), ".", ""), 14)	
		
		//"12.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][35][2]+aMes[nI][2][48][1], 14, 2), ".", ""), 14)

		cRegistro += DACONFil (Replicate("0",332), 332)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado                       
		DACONGrava(cRegistro,nHandle)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Base de Cแlculo  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R18A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("02", 2)//Coluna
		
		//01.Receita de Vendas de Bens e Servi็os - Aliquota 0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero ((aMes[nI][2][8][2]-(aMes[nI][2][19][2]+aMes[nI][2][15][2])), 14, 2), ".", ""), 14)
	
		//02.Demais Receitas - - Aliquota 0,03% -Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (aMes[nI][2][9][2]+aMes[nI][2][39][1], 14, 2), ".", ""), 14)
		
		//03.receita tributada no regime de substitui็ใo tributแria - alํq.0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//04.Total da Cofins apurada แ aliquota de 0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"05.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"06.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"07.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"08.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"09.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"10.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"11.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"12.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
			
		cRegistro += DACONFil (Replicate("0",332), 332)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado    
		DACONGrava(cRegistro,nHandle)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColuna Contribui็ใo   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nTotReg++
		cRegistro := DACONFil ("R18A", 4)
		cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
		cRegistro += DACONFil ("03", 2)//Coluna
		
		nCont1 := (((aMes[nI][2][8][2]+aMes[nI][2][51][1])-(aMes[nI][2][19][2]+aMes[nI][2][15][2])))*(0.03)
		nCont2 := ((aMes[nI][2][9][2]+aMes[nI][2][39][1])-(aMes[nI][2][11][2]+aMes[nI][2][16][2]))*(0.03)
		
		//01.Receita de Vendas de Bens e Servi็os - Aliquota 0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont1, 14, 2), ".", ""), 14)
		
		//02.Demais Receitas - - Aliquota 0,03% -Outras Receitas entrarao nesta linha
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont2, 14, 2), ".", ""), 14)
		
		//03.receita tributada no regime de substitui็ใo tributแria - alํq.0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//04.Total da Cofins apurada แ aliquota de 0,03%
		cRegistro+= DACONFil ("0"+StrTran (StrZero (nCont1+nCont2, 14, 2), ".", ""), 14)
		
		//"05.Receita Tributada a Aliquota Zero"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"06.Receita Tributada a Aliqota Zero-Revenda Prod. Sujeitos Trib. Monof."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"07.Receita de Vendas de Bens do Ativo Permanente"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
		//"08.Receita sem Incidencia da Contribuicao - Exportacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"09.Receita Isenta e Demais Receitas sem Incid.Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"10.Receita com Suspensao da Contribuicao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"11.Receita de Revenda Dec.Operacoes Suj.Subs.Tribut."
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)	
		
		//"12.Receita Tributada pelo RET -Patrimonio de Afetacao"
		cRegistro+= DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
		
			
		cRegistro += DACONFil (Replicate("0",332), 332)//Reservado
		cRegistro += DACONFil ("0000000000", 10)//Reservado	
		DACONGrava(cRegistro,nHandle)
		
	Next
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG19Aณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 19A                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaMes -> Array contendo as informacoes das fichas           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG19A(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG19A(nHandle,aMes,nTotReg)
Local cMes		:= ""
Local nMes		:= 0
Local cCod		:= ""
Local nCof		:= 0
Local nItem1	:= 0
Local nItem2	:= 0
Local nItem3	:= 0
Local nI 		:= 0
Local cRegistro := ""
Local n09A_25	:= 0    

	//Varrer o array por m๊s
	For nI:=1 To Len(aMes)
		nMes := aMes[nI,1]
		cMes := StrZero(nMes,2)
		dbSelectArea("TMP")
		If dbSeek(cMes)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณFicha 19A -Calculo da Cofins- Alํquotas Diferenciadas 	ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nCof := TMP->COFINS
			cCod := TMP->CODIGO
			While !Eof() .And. TMP->MES == cMes
				While !Eof() .And. TMP->MES == cMes .And. TMP->CODIGO == cCod
					Do Case
						Case TMP->ITEM == "01"	;	nItem1 := TMP->VALOR
						Case TMP->ITEM == "02"	;	nItem2 := TMP->VALOR
						Case TMP->ITEM == "03"	;	nItem3 := TMP->VALOR				
					EndCase			
					dbSelectArea("TMP")
					dbSkip()
				Enddo
				
				nTotReg++
				cRegistro := DACONFil ("R19A", 4)
				cRegistro += DACONFil (Replicate("0",9-Len(AllTrim(cCod)))+AllTrim(cCod),9)// C๓digo Produto
				cRegistro += DACONFil (StrZero(Month(mv_par02),2),2) //M๊s do Demonstrativo
				cRegistro += DACONFil ("0"+StrTran (StrZero (nItem1, 14, 2), ".", ""), 14)//Receita
				cRegistro += DACONFil ("0"+StrTran (StrZero (nItem1-(nItem2+nItem3), 14, 2), ".", ""), 14)//Base de Calculo
				cRegistro += DACONFil (Replicate("0",12), 12)//Quantidade
				cRegistro += DACONFil ("0"+StrTran (StrZero (nCof, 7, 4), ".", ""), 7)//Aliquota
				cRegistro += DACONFil ("0"+StrTran (StrZero ((((nItem1-(nItem2+nItem3))*nCof)/100), 14, 2), ".", ""), 14)//Valor Apurado
	       		cRegistro += DACONFil ("0000000000", 10)//Reservado	    
	       		
	       		n09A_25   += (((nItem1-(nItem2+nItem3))*nCof)/100)
	       		
				DACONGrava(cRegistro,nHandle)
				
				nCof    := TMP->COFINS
				cCod 	:= TMP->CODIGO		
				nItem1	:= 0
				nItem2	:= 0
				nItem3	:= 0
			Enddo
		Endif
	Next	
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREG30 ณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta os registros da ficha 30                  บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณaWizard -> Array contendo as informacoes da Wizard         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREG30(aWizard)                                            บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREG30(nHandle,aWizard,nTotReg,aFilsCalc)
Local nOrdem    := 0
Local cCGCAnt
Local cChaveSe1
Local cCodCli	:= ""
Local cLojCli	:= ""
Local cNomCli	:= "" 
Local cRecPIS	:= ""
Local cRecCOF	:= ""
Local cCalcPis	:= ""
Local cCalcCof	:= ""
Local cRetPis	:="5952"
Local cRetCof	:="5952"
Local cRegistro := ""
Local cFilialde := ""
Local cFilialAte:= ""
Local cAliasSE1 := "SE1"
Local lQuery    := .F.
Local lContrAbt := !Empty( SE1->( FieldPos( "E1_SABTPIS" ) ) ) .And. !Empty( SE1->( FieldPos( "E1_SABTCOF" ) ) ) .And. ; 
						 !Empty( SE1->( FieldPos( "E1_SABTCSL" ) ) ) 
Local nIndexSE1 := 0
Local cIndexSe1 := ""
Local cEntCli   := "" 
Local nTotal	:= 0 
Local nContador	:= 0
Local cCodLojQ	:= "" 
Local nNumTit   := ""
Local nXSE1		:= 0
Local nValPis	:= 0
Local nValCof	:= 0
Local nVL10925	:= SuperGetMv("MV_VL10925",.F.,0)
Local cArqTrab	:= ""       
Local lFWCodFil := FindFunction("FWCodFil")
Local lGestao	:= Iif( lFWCodFil, ( "E" $ FWSM0Layout() .And. "U" $ FWSM0Layout() ), .F. )	// Indica se usa Gestao Corporativa
Local cFilIn := ""
Local nP := 0   
Local aTotal := {}
Local nCont  := 0

cFilIn   := Criavar("E1_FILIAL",.F.)

For nP := 1 to Len(aFilsCalc)
	If aFilsCalc[nP][1] == .T.  				
		cFilIn += "/" + aFilsCalc[nP][2]
	EndIf		
Next nP    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGera arquivo temporario para impressao da ficha 30     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
GeraTmp()

Pergunte("MTR971",.F.)

If TcSrvType()<>"AS/400"
	cFilialDe		:= 	cFilAnt
	cFilialAte		:= 	cFilAnt
	
	mv_par04    := ""
	mv_par05    := ""
Else
	cFilialDe    := mv_par04
	cFilialAte   := mv_par05
EndIf	
If Empty(cFilialDe) .And. Empty(cFilialAte)
	cFilialDe  := cFilAnt
	cFilialAte := cFilAnt
Endif

dbSelectArea("SE1")
dbSetOrder(2)//Por Codigo

cChaveSe1 := "E1_CLIENTE+E1_LOJA+E1_NUM"

#IFDEF TOP
	
	If TcSrvType()<>"AS/400"
	    lQuery := .T.
		cAliasSE1 := "QRYSE1"
		cOrder := "CODIGO,LOJA,NUMERO"
		cQuery := "SELECT A1_COD CODIGO,A1_LOJA LOJA,A1_NOME NOMECLI,A1_CGC CGC,A1_RECPIS RECPIS,A1_RECCOFI RECCOF,"
		cQuery += "E1_PIS PIS,E1_COFINS COFINS,E1_NATUREZ NATUREZA,ED_CALCCOF CALCCOF,ED_CALCPIS CALCPIS,"	
		cQuery += "E1_VALOR VALOR,E1_NUM NUMERO,E1_EMISSAO EMISSAO"
		If lContrAbt
			cQuery += ",E1_SABTPIS SABTPIS,E1_SABTCOF SABTCOF, E1_SABTCSL SABTCSL"
		Endif
		cQuery += " FROM "+RetSqlName("SE1")+" SE1,"
		cQuery +=         RetSqlName("SA1")+" SA1, "
		cQuery +=         RetSqlName("SED")+" SED "
		cQuery += " WHERE "
		If !Empty(xFilial("SE1"))
           	If !lGestao .Or. FWModeAccess("SE1",3) == "E"
				cQuery += "SE1.E1_FILIAL = '" + cFilAnt + "' AND " 
			Else
				If FWModeAccess("SE1",3) == "C"
					cQuery += "SE1.E1_FILIAL = '" +PadR(Substr(cFilAnt,1,Len(FWSM0Layout(,1)) +Len(FWSM0Layout(,2))),FWSizeFilial())  +"' AND "
				ElseIf FWModeAccess("SE1",2) == "C"
					cQuery += "SE1.E1_FILIAL = '" +PadR(Substr(cFilAnt,1,Len(FWSM0Layout(,1))),FWSizeFilial()) +"' AND "
				ElseIf FWModeAccess("SE1",1) == "C"
					cQuery += "SE1.E1_FILIAL = '" +Space(FWSizeFilial()) +"' AND "
				EndIf
			Endif
		Else 
			cQuery += "SE1.E1_FILIAL = '" + xFilial("SE1") + "' AND "
			cQuery += "SE1.E1_FILORIG = '" + cFilAnt + "' AND " 
		EndIf	
		cQuery += " SA1.A1_FILIAL   = '" + xFilial("SA1") + "'"
		cQuery += " AND SA1.A1_PESSOA <> 'F'"
		cQuery += " AND SED.ED_FILIAL   = '" + xFilial("SED") + "'"
		cQuery += " AND SE1.D_E_L_E_T_  <> '*' "
		cQuery += " AND SA1.D_E_L_E_T_  <> '*' "
		cQuery += " AND SE1.E1_CLIENTE  =  SA1.A1_COD"
		cQuery += " AND SE1.E1_LOJA	    =  SA1.A1_LOJA"
		cQuery += " AND SE1.E1_NATUREZ  =  SED.ED_CODIGO"
		cQuery += " AND SE1.E1_CLIENTE  between '" + aWizard[4][1] + "' AND '" + aWizard[4][2] + "'"
		cQuery += " AND SE1.E1_LOJA     between '" + aWizard[4][3] + "' AND '" + aWizard[4][4] + "'"
		cQuery += " AND (E1_PIS > 0 OR E1_COFINS > 0)"
		cQuery += " AND (E1_SABTPIS = 0 OR E1_SABTCOF = 0)" //pegar apenas os tํtulos que houve reten็ใo 
		cQuery += " AND SE1.E1_BAIXA  between '" + aWizard[4][7]  + "' AND '" + aWizard[4][8] + "'"
	   	cQuery += " ORDER BY "+ cOrder
		cQuery := ChangeQuery(cQuery)                         

		If Select(cAliasSE1) > 0
			(cAliasSE1)->(DbCloseArea())
		EndIf
	
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasSE1, .F., .T.)
		
	Else
#ENDIF
	cIndexSe1 := CriaTrab(nil,.f.)
	IndRegua(cAliasSE1,cIndexSe1,cChaveSe1,,DaconIndR(aWizard),STR0009)  //"Selecionando Registros..."
	nIndexSE1 := RetIndex("SE1")
	#IFNDEF TOP
		dbSetIndex(cIndexSe1+OrdBagExt())
	#ENDIF
	dbSelectArea(cAliasSE1)
	dbSetOrder(nIndexSE1+1)
    ProcRegua(LastRec())
    dbGoTop()

#IFDEF TOP
	Endif    
#ENDIF

(cAliasSE1)->(dbGoTop())	// Retornando ao primeiro registro

While !(cAliasSE1)->(Eof())
	cCodLojQ 	:= AllTrim((cAliasSE1)->(CODIGO+LOJA)) //-- Primeiro CLIENTE+LOJA 
	nNumTit		:= (cAliasSE1)->NUMERO //numero nota
	nTotal		:= 0
	nValPis		:= 0
	nValCof		:= 0
	While cCodLojQ == (cAliasSe1)->(CODIGO+LOJA) 
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณRodrigo Aguilar (16/05/2012)                                                    ณ
		//ณ                                                                                ณ
		//ณNa query eu busco todos os titulos de retencao existentes no periodo informado, ณ
		//ณordenando pela chave (Cliente+Loja) e pelo numero do documento, assim garanto   ณ
		//ณque quando o valor da base de calculo ultrapassar o nVl10925 estarei exatamente ณ
		//ณposicionado no titulo que gerara o TX(PIS e COFINS), assim busco os valores dos ณ
		//ณcampos E1_PIS e E1_COFINS que contem o valor acumulado de todos os valores      ณ
		//ณretidos nos titulos anteriores.                                                 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		While cCodLojQ == (cAliasSe1)->(CODIGO+LOJA) .And. !(cAliasSE1)->(Eof()) //-- Acumulador dos valores para compara็ใo com o parโmetro MV_VL10925
			nTotal += (cAliasSE1)->Valor 
			AADD(aTotal,{(cAliasSE1)->PIS,(cAliasSE1)->COFINS})
			(cAliasSE1)->(dbSkip())
			nContador++ 
		Enddo
		
		//-- Valida็ใo para reten็ใo dos impostos PIS, COFINS e CSLL
		If nTotal > nVL10925 
			FOR nCont := 1 TO LEN(aTotal)
				nValPis += aTotal[nCont,1]
				nValCof += aTotal[nCont,2]
			NEXT nCont
		EndIf
		
		ASIZE(aTotal,0)
		
		//-- Posisionando no ๚ltimo registo que contem os valores aglutinados
		(cAliasSE1)->(dbGoTop())	// Retornando ao primeiro registro

		For nXSE1 := 1 To nContador-1
			(cAliasSE1)->(dbSkip())
		Next
		
		// Se existir apenas 1 nota com valor menorou igual a 5000,00 buscar notas anteriores no mesmo m๊s.
		If nTotal <= nVL10925
			nTotal :=DaconRetTit(nTotal,cAliasSE1,cCodLojQ,lContrAbt,cFilialDe,cFilialAte,cFilIn)
		EndIf	
	  	If nTotal > nVL10925
			If !lQuery
				dbSelectArea("SA1")
				dbSetOrder(1)
				SA1->(dbSeek(xFilial("SA1")+(cAliasSE1)->CODIGO+(cAliasSE1)->LOJA))
				cCodCli		:= SA1->A1_COD
				cLojCli		:= SA1->A1_LOJA
				cNomCli		:= SA1->A1_NOMECLI                       
				cCGCAnt		:= SA1->A1_CGC
				cRecPIS		:= SA1->A1_RECPIS
				cRecCOF		:= SA1->A1_RECCOFI
				cEntCli     := Iif(Empty(SA1->(FieldPos("A1_ENTID" ))),"00",A1_ENTID)
				dbSelectArea("SED")
				dbSetOrder(1)
				SED->(dbSeek(xFilial("SED")+(cAliasSE1)->NATUREZA))
		        cCalcPis	:= SED->ED_CALCPIS
		        cCalcCof	:= SED->ED_CALCCOF
			Else
				cCodCli		:= (cAliasSE1)->CODIGO  
				dbSelectArea("SA1")
				dbSetOrder(1)
				SA1->(dbSeek(xFilial("SA1")+(cAliasSE1)->CODIGO+(cAliasSE1)->LOJA))
				cEntCli     := Iif(Empty(SA1->(FieldPos("A1_ENTID" ))),"00",A1_ENTID)
				cLojCli		:= (cAliasSE1)->LOJA
				cNomCli		:= (cAliasSE1)->NOMECLI                       
				cCGCAnt		:= (cAliasSE1)->CGC
				cRecPIS		:= (cAliasSE1)->RECPIS
				cRecCOF		:= (cAliasSE1)->RECCOF
		        cCalcPis	:= (cAliasSE1)->CALCPIS
		        cCalcCof	:= (cAliasSE1)->CALCCOF		
				
			EndIf
			
			#IFDEF TOP
				
			//Cliente calcula ambos os impostos e a Natureza tbm
		   	If cCalcPis == "S" .and. cCalcCof == "S" 
		   		//Codigo Retencao
				If cEntCli == "00"//Pessoas Jurํdicas de Direito Privado
					If cRecPIS$"1S" .and. cRecCOF$"1S"
						cRetPis:="5952"
						cRetCof:="5952"
					Else
						cRetPis:="5979"
						cRetCof:="5960"
			   		Endif	
				ElseIf cEntCli=="01"//Orgใos,Autarquia e funda็๕es dos Estados, DF e Municํpios
					If cRecPIS$"1S" .and. cRecCOF$"1S"
						cRetPis:="4085"
						cRetCof:="4085"
					Else
						cRetPis:="4409"
						cRetCof:="4407"
			   		Endif	
				ElseIf cEntCli=="02"//Aquisi็ใo de Autope็as
					cRetPis:="3746"
					cRetCof:="3770"
				ElseIf cEntCli=="03"//Empresa P๚blica/Sociedade Economia Mista/PJ
					cRetPis:="6147"
					cRetCof:="6147"
				ElseIf cEntCli=="04"//Empresa P๚blica/Sociedade Economia Mista/PJ - Transporte de Passageiros
					cRetPis:="6175"
					cRetCof:="6175"
				ElseIf cEntCli=="05"//Empresa P๚blica/Sociedade Economia Mista/PJ - Servicos Prestados por Financeiras
					cRetPis:="6188"
					cRetCof:="6188"
				ElseIf cEntCli=="06"//Empresa P๚blica/Sociedade Economia Mista/PJ - Demais Servi็os
					cRetPis:="6190"
					cRetCof:="6190"
				ElseIf cEntCli=="07"//Empresa P๚blica/Sociedade Economia Mista/Demais Entidades
					cRetPis:="6230"
					cRetCof:="6243"
				ElseIf cEntCli=="08"//Empresa P๚blica/Sociedade Economia Mista/PJ - Associa็๕es Profissionais ou Assemelhadas
					cRetPis:="8863"
					cRetCof:="8863"
				ElseIf cEntCli=="09"//Empresa P๚blica/Sociedade Economia Mista/PJ - Combustํveis
					cRetPis:="9060"
					cRetCof:="9060"
				ElseIf cEntCli=="10"//Pagamentos nใo Especificados"},,})//Codigos da Receita
					If cRecPIS$"1S" .and. cRecCOF$"1S"
						cRetPis:="9997"
						cRetCof:="9997"
					Else
						cRetPis:="9999"
						cRetCof:="9998"
			   		Endif	
			   	Endif		
			   	
				DbSelectArea("TRB")
				If !TRB->(dbseek(cCodCli+cLojCli+cRetPis)) 
					RecLock("TRB",.T.)	
					TRB->CODIGO		:= cCodCli
					TRB->LOJA		:= cLojCli
					TRB->NOMECLI	:= cNomCli 
					TRB->CGC		:= cCGCAnt
					If nTotal > nVL10925
						TRB->VALBASE	:= nTotal
					Else
						TRB->VALBASE	:= (cAliasSE1)->VALOR
					EndIf
				   	TRB->VALPIS		:= IIf(nValPis > 0,nValPis,(cAliasSE1)->PIS)
					TRB->VALCOF		:= IIf(nValCof > 0,nValCof,(cAliasSE1)->COFINS)
					TRB->RETPIS     := cRetPis
					TRB->RETCOF     := cRetCof
					If lContrAbt
						TRB->SABTCOF   := (cAliasSE1)->SABTPIS
						TRB->SABTCSL   := (cAliasSE1)->SABTCSL
						TRB->SABTPIS   := (cAliasSE1)->SABTPIS	
					Else
						TRB->SABTCOF   := 0
						TRB->SABTCSL   := 0
						TRB->SABTPIS   := 0
					Endif
					MSUnlock()         
			    Else                   
					RecLock("TRB",.F.)	
					If nTotal > nVL10925
						TRB->VALBASE	+= nTotal
					Else
						TRB->VALBASE	+= (cAliasSE1)->VALOR
					EndIf
					TRB->VALPIS		+= IIf(nValPis > 0,nValPis,(cAliasSE1)->PIS)
					TRB->VALCOF		+= IIf(nValCof > 0,nValCof,(cAliasSE1)->COFINS)
					If lContrAbt
						TRB->SABTCOF   += (cAliasSE1)->SABTPIS
						TRB->SABTCSL   += (cAliasSE1)->SABTCSL
						TRB->SABTPIS   += (cAliasSE1)->SABTPIS	
					EndIf
					MSUnlock()
			    EndIf
			EndIf
		
			#ENDIF
			dbSelectArea(cAliasSE1)
	  EndIf
	(cAliasSE1)->(dbSkip())
	Enddo
Enddo
	
dbSelectArea("TRB")//TRB
dbGoTop()
	//Quando for CNPJ ou Cod. Ret. diferente gero o registro
While !EOF()
    //Se for Codigo de reten็ใo diferente gero um registro para cada senใo aglutino em um unico
	If 	TRB->RETCOF<>TRB->RETPIS
		If TRB->VALCOF>0
			nTotReg++
			nOrdem++
			cRegistro := DACONFil ("R30",4)
			If Val(SubStr(aWizard[1][3],1,3)) >= 220
				cRegistro += DACONFil (StrZero(nOrdem,4),4)
			Else
				cRegistro += DACONFil (StrZero(nOrdem,3),3)
			EndIf
			cRegistro += DACONFil (SubStr(TRB->CGC,1,14),14)
			cRegistro += DACONFil (TRB->RETCOF,4)
			cRegistro += DACONFil ("0"+StrTran (StrZero (TRB->VALBASE, 14, 2), ".", ""), 14)
			cRegistro += DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			cRegistro += DACONFil ("0"+StrTran (StrZero (TRB->VALCOF, 14, 2), ".", ""), 14)
			cRegistro += DACONFil ("0000000000", 10)//Reservado
	
			DACONGrava(cRegistro,nHandle)
		EndIf
		
		If TRB->VALPIS>0
			nTotReg++
			nOrdem++
			cRegistro := DACONFil ("R30",4)
			If Val(SubStr(aWizard[1][3],1,3)) >= 220
				cRegistro += DACONFil (StrZero(nOrdem,4),4)
			Else
				cRegistro += DACONFil (StrZero(nOrdem,3),3)
			EndIf
			cRegistro += DACONFil (SubStr(TRB->CGC,1,14),14)
			cRegistro += DACONFil (TRB->RETPIS,4)
			cRegistro += DACONFil ("0"+StrTran (StrZero (TRB->VALBASE, 14, 2), ".", ""), 14)
			cRegistro += DACONFil ("0"+StrTran (StrZero (TRB->VALPIS, 14, 2), ".", ""), 14)
			cRegistro += DACONFil ("0"+StrTran (StrZero (0, 14, 2), ".", ""), 14)
			cRegistro += DACONFil ("0000000000", 10)//Reservado
	
			DACONGrava(cRegistro,nHandle)
		EndIf
	Else
		nTotReg++
		nOrdem++
		cRegistro := DACONFil ("R30",4)
		If Val(SubStr(aWizard[1][3],1,3)) >= 220
			cRegistro += DACONFil (StrZero(nOrdem,4),4)
		Else
			cRegistro += DACONFil (StrZero(nOrdem,3),3)
		EndIf
		cRegistro += DACONFil (SubStr(TRB->CGC,1,14),14)
		cRegistro += DACONFil (TRB->RETCOF,4)
		cRegistro += DACONFil ("0"+StrTran (StrZero (TRB->VALBASE, 14, 2), ".", ""), 14)
		cRegistro += DACONFil ("0"+StrTran (StrZero (TRB->VALPIS, 14, 2), ".", ""), 14)
		cRegistro += DACONFil ("0"+StrTran (StrZero (TRB->VALCOF, 14, 2), ".", ""), 14)
		cRegistro += DACONFil ("0000000000", 10)//Reservado

		DACONGrava(cRegistro,nHandle)
	EndIf
	dbSkip()
Enddo	

#IFDEF TOP
	dbSelectArea("SE1")
	dbClearFil()
	RetIndex( "SE1" )
	If !Empty(cIndexSE1)
		FErase (cIndexSE1+OrdBagExt())
	Endif
	dbSetOrder(1)
	TRB->(dbCloseArea())
	fErase( cArqTrab + GetDBExtension() )
	fErase( cArqTrab + OrdBagExt() )

#ELSE
	(cAliasSE1)->(dbCloseArea())	
	dbSelectArea("SE1")
	dbCloseArea()
	ChKFile("SE1")
	dbSelectArea("SE1")
	dbSetOrder(1)
	TRB->(dbCloseArea())
#ENDIF

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณDaconIndR ณ Autor ณ Cleber Stenio         ณ Data ณ 14.09.09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณMonta Indregua para geracao da ficha 30   	              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ DaconMS                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
#IFNDEF TOP
	Static Function DaconIndR(aWizard)
	Local cFiltro
    Local cFilialDe  := ""
	Local cFilialAte := ""
	Pergunte("MTR971",.F.)
	cFilialDe  := MV_PAR04
	cFilialAte := MV_PAR05
	If Empty(cFilialDe) .And. Empty(cFilialAte)
		cFilialDe  := cFilAnt
		cFilialAte := cFilAnt
	Endif
		
	cFiltro := ' E1_FILIAL>="'+cFilialDe+'".AND.'
	cFiltro := ' E1_FILIAL<="'+cFilialAte+'".AND.'
	cFiltro += ' E1_CLIENTE>="'+aWizard[4][1]+'" .AND. E1_CLIENTE<="'+aWizard[4][2]+'" .AND.'
	cFiltro += ' E1_LOJA>="'+aWizard[4][3]+'" .AND. E1_LOJA<="'+aWizard[4][4]+'" .AND.'
	cFiltro += ' (E1_PIS > 0 .OR. E1_COFINS > 0) .AND.' 
	cFiltro += ' DTOS(E1_VENCREA) >="'+aWizard[4][7]+'".And.DTOS(E1_VENCREA)<="'+aWizard[4][8]+'".AND.'
	cFiltro += ' DTOS(E1_EMISSAO) >="'+aWizard[4][5]+'".And.DTOS(E1_EMISSAO)<="'+aWizard[4][6]+'".AND.'
	cFiltro += ' DTOS(E1_EMISSAO) <="'+DTOS(dDataBase)+'" .AND.'
	cFiltro += ' (E1_SABTPIS=0 .OR. E1_SABTCOF = 0)'//pegar apenas os tํtulos que houve reten็ใo 

	Return cFiltro
#ENDIF
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMREGFimณ Autor ณCleber Stenio dos Santosณ Data ณ01.09.09 ณ  ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDescricao ณFuncao que monta Final do arquivo                          บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                    บฑฑ
ฑฑบ          ณ                                                    		 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณnTotReg -> total de registros					             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNenhum                                                     บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณMREGFim(@aMes)                                             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao Efetuada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MREGFim(nHandle,nTotReg)
Local cRegistro   := ""

cRegistro += DACONFil ("T9",2)
cRegistro += DACONFil (StrZero(nTotReg,5),5) //Qtd de Registros referentes as fichas
cRegistro += DACONFil (Space(226), 226)//Reservado
cRegistro += DACONFil ("0000000000", 10)//Reservado

DACONGrava(cRegistro,nHandle)

Return                                                                

 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณDaconRetTit ณ Autor ณ Gileno Pereira      ณ Data ณ 07.06.11 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณQuando tํtulo que reteve impostos for pago em atraso, pegar ณฑฑ
ฑฑ titulos anteriores considerando data de emissใo.                        ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ DaconMS                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                            
Static Function DaconRetTit(nTotal,cAliasSE1,cCodLojQ,lContrAbt,cFilialDe,cFilialAte,cFilIn)
                
Local cQuery := ""
Local cAliasCli := "QCLISE1" 
cOrder := "CODIGO,LOJA"
cQuery := "SELECT A1_COD CODIGO,A1_LOJA LOJA,A1_NOME NOMECLI,A1_CGC CGC,A1_RECPIS RECPIS,A1_RECCOFI RECCOF,"
cQuery += "E1_PIS PIS,E1_COFINS COFINS,E1_NATUREZ NATUREZA,ED_CALCCOF CALCCOF,ED_CALCPIS CALCPIS,"	
cQuery += "E1_VALOR VALOR,E1_NUM NUMERO,E1_EMISSAO EMISSAO, E1_BAIXA BAIXA"
If lContrAbt
	cQuery += ",E1_SABTPIS SABTPIS,E1_SABTCOF SABTCOF, E1_SABTCSL SABTCSL"
Endif
cQuery += " FROM "+RetSqlName("SE1")+" SE1,"
cQuery +=         RetSqlName("SA1")+" SA1, "
cQuery +=         RetSqlName("SED")+" SED "

cQuery += "WHERE SE1.E1_FILIAL IN " + FormatIn(cFilIn,"/") + ""
cQuery += " AND SA1.A1_FILIAL   = '" + xFilial("SA1") + "'"
cQuery += " AND SED.ED_FILIAL   = '" + xFilial("SED") + "'"
cQuery += " AND SE1.D_E_L_E_T_  <> '*' "
cQuery += " AND SA1.D_E_L_E_T_  <> '*' "
cQuery += " AND SE1.E1_CLIENTE  =  SA1.A1_COD"
cQuery += " AND SE1.E1_LOJA	    =  SA1.A1_LOJA"
cQuery += " AND SE1.E1_NATUREZ  =  SED.ED_CODIGO" 
cQuery += " AND SE1.E1_CLIENTE  = '" + (cAliasSE1)->CODIGO +"'          
cQuery += " AND SE1.E1_LOJA     = '" + (cAliasSE1)->LOJA + "' 
cQuery += " AND (E1_PIS > 0 OR E1_COFINS > 0)"
cQuery += " AND (E1_SABTPIS = 0 OR E1_SABTCOF = 0)"  
cQuery += " AND SE1.E1_EMISSAO  between '" + Substr((cAliasSE1)->EMISSAO,1,6)+"01"  + "' AND '" + Substr((cAliasSE1)->EMISSAO,1,6)+"31" +"'"
cQuery += " ORDER BY "+ cOrder
cQuery := ChangeQuery(cQuery)

dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasCli, .F., .T.)

nTotal :=0
 
While !Eof()
	If(cAliasCli)->BAIXA <> " "  //Se o tํtulo foi baixado fa็o acumulo dos valores das notas para formar a base de cแlculo
		nTotal += (cAliasCli)->VALOR    
	EndIf
	Skip()
EndDo 
(cAliasCli)->(dbCloseArea())	
Return(nTotal) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออัออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออหออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDACONFil   บAutorณ                     Cleber Stenio                         บDataณ  02/09/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออสออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณEncaixa conteudo em espaco especificado.                                                        บฑฑ
ฑฑบ          ณ                                                                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                                                         บฑฑ
ฑฑบ          ณ                                                                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcConteudo -> String a ser tratada                                                               บฑฑ
ฑฑบ          ณnTam -> Tamanho a ser transformado                                                              บฑฑ
ฑฑบ          ณ                                                                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณcRetorno -> String ja tratada                                                                   บฑฑ
ฑฑบ          ณ                                                                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณDACONFil (cConteudo, nTam)                                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/	
Static Function DACONFil (cConteudo, nTam)
	Local	cRetorno	:=	""

	cConteudo	:=	Iif (cConteudo==NIL, "", cConteudo)
	If (Len (cConteudo)>nTam)
		cRetorno	:=	SubStr (cConteudo, 1, nTam)
	Else
		cRetorno	:=	cConteudo+Space (nTam-Len (cConteudo))
	Endif
Return (cRetorno)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออัออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออหออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDACONGrava บAutorณ                     Cleber Stenio dos Santos              บDataณ  02/09/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออสออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณGrava registro no arquivo texto.                                                                บฑฑ
ฑฑบ          ณ                                                                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณNenhuma                                                                                         บฑฑ
ฑฑบ          ณ                                                                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcConteudo -> Conteudo a ser gravado no arquivo texto.                                           บฑฑ
ฑฑบ          ณnHandle -> Handle do arquivo texto.                                                             บฑฑ
ฑฑบ          ณ                                                                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ.T.                                                                                             บฑฑ
ฑฑบ          ณ                                                                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณDACONGrava (cConteudo,nHandle)                                                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/	
Static Function DACONGrava (cConteudo, nHandle)
	cConteudo += Chr (13)+Chr (10)
	
	If !(lEnd)
		FWrite (nHandle, cConteudo, Len (cConteudo))
	Endif
Return (.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณProgram   ณGeraTmp   ณ Autor ณCleber Stenio          ณ Data ณ  11/11/2009    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณGera arquivo temporario para impressao da ficha 30                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณDACONMS                                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                                                                
Static Function GeraTmp()

Local aCampos	:= {}
Local cArqTrab	:= ""

aCampos	:= {	{"CODIGO"	,"C",06,0 },;
				{"LOJA"	,"C",02,0 },;
				{"NOMECLI"	,"C",40,0 },;
				{"CGC"		,"C",14,0 },;
				{"RETPIS"	,"C",TamSx3("E2_CODRET")[1],0 },;
				{"RETCOF"	,"C",TamSx3("E2_CODRET")[1],0 },;
				{"VALBASE"  ,"N",17,2 },;
				{"VALPIS"	,"N",17,2 },;
				{"VALCOF"	,"N",17,2 },;
				{"SABTCSL"	,"N",17,2 },;
				{"SABTCOF"	,"N",17,2 },;
				{"SABTPIS"	,"N",17,2 }} 
cArqTrab := CriaTrab( aCampos )
dbUseArea( .T.,, cArqTrab, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )
IndRegua("TRB",cArqTrab,"CODIGO+LOJA+RETPIS",,,)				

Return Nil
