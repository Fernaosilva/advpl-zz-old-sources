#INCLUDE "rwmake.ch"
#include 'protheus.ch'
/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑ Programa = GESROM  													   ฑฑ
ฑฑ Autor = Roberto Zaniboni                                                ฑฑ
ฑฑ Data = 05/11/14   													   ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ Descricao = Rotina que gerencia os romaneios de transporte              ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ Uso = Nitere - PCP                                                      ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/                 
User Function GESROM
// Declaracao de Variaveis private
// Nome da tela
Private cCadastro := "Gestใo de romaneio"
                                
// Cores da legenda
PRIVATE	aCores 		:= {{"Empty(Alltrim(Dtos(ZG_DTSAID))) .And. !Empty(Alltrim(Dtos(ZG_DTEMIS)))",'ENABLE' 		},;										//Romaneio aberto
						{"Empty(Alltrim(Dtos(ZG_DTBAIX))) .And. !Empty(Alltrim(Dtos(ZG_DTSAID)))",'BR_AMARELO'	},;										//Romaneio fechado
						{"!Empty(Alltrim(Dtos(ZG_DTBAIX))) .And.  !Empty(Alltrim(Dtos(ZG_DTSAID))) .And. !Empty(Alltrim(Dtos(ZG_DTEMIS)))",'DISABLE'}};	//Romaneio baixado

// Monta um aRotina proprio                                            
Private aRotina := {{"Pesquisar"	,"AxPesqui"		,0,1} ,;
             		{"Visualizar"	,"AxVisual"		,0,2} ,;
             		{"Incluir"		,"AxInclui"		,0,3} ,;
             		{"Excluir"		,"u_DeletaSZG()",0,5} ,;
             		{"Apont. NF"	,"u_ApontNF()"	,0,3} ,;
             		{"Apont. NSE"	,"u_ApontNSE()"	,0,3} ,;
             		{"Fechamento"	,"u_FechRom()"	,0,3} ,;
					{"Estor. Fecha"	,"u_EstFech()"	,0,3} ,;             		
             		{"Baixa"		,"u_BaixaRom()"	,0,3} ,;
					{"Estor. Baixa"	,"u_EstBaixa()"	,0,3} ,;             		
             		{"Legenda"		,"u_Legend()"	,0,3}}
                          
// Validacao para a exclusao. Pode-se utilizar ExecBlock
Private cDelFunc := ".T." 
                       
// Tabela padrao
Private cString := "SZG"

// Acessa tabela
DbSelectArea("SZG")
DbSetOrder(1)

// Monta browse
MBrowse(6,1,22,75,cString,,,,,,aCores)

Return    
/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑ Programa = LEGEND  													   ฑฑ
ฑฑ Autor = Roberto Zaniboni                                                ฑฑ
ฑฑ Data = 05/11/14   													   ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ Descricao = Rotina que apresenta a legenda                              ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ Uso = Nitere - PCP                                                      ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/     
User Function LEGEND()            
// Declaracao de variaveis locais
Local aCores 	:= {}

aCores := {	{"ENABLE"		,"Romaneio aberto"	},;
			{"BR_AMARELO"	,"Romaneio fechado"	},;
			{"DISABLE"		,"Romaneio baixado" }}  

BrwLegenda(cCadastro,"Legenda",aCores)

Return(.T.)         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGESROM    บAutor  ณMicrosiga           บ Data ณ  05/16/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function BaixaRom()
Local dEdit1	:= ctod('')
Local oEdit1
local lExec		:= .f.

// Variaveis Private da Funcao
Private _oDlg_				// Dialog Principal

If Alltrim(Dtos(ZG_DTSAID)) == ""

    Aviso("Aten็ใo","Romaneio aberto, efetuar o fechamento antes de baixar!!!",{"Ok"},2)
    Return	 

Endif    

DEFINE MSDIALOG _oDlg_ TITLE "Dt. de Entrega real" FROM C(178),C(181) TO C(331),C(607) PIXEL

	// Cria as Groups do Sistema
	@ C(010),C(011) TO C(067),C(209) LABEL "Dt. Entrega real : " PIXEL OF _oDlg_

	// Cria Componentes Padroes do Sistema
	@ C(035),C(018) Say "Dt. real de entrega : " Size C(050),C(008) COLOR CLR_BLACK PIXEL OF _oDlg_
	@ C(035),C(097) MsGet oEdit1 Var dEdit1 Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg_
	@ C(059),C(156) Button "Confirmar" Size C(037),C(012) PIXEL OF _oDlg_ action(lExec := .t.,_oDlg_:end())

ACTIVATE MSDIALOG _oDlg_ CENTERED 

if  lExec

	Reclock("SZG",.F.)
		
		zG_dtentre	:= dEdit1
		ZG_DTBAIX	:= Date()
		ZG_USERLBA	:= Alltrim(Substr(CUSUARIO,7,15))
									
	Msunlock()
		
	Aviso("Aten็ใo","Romaneio baixado com sucesso!!",{"Ok"},2)
else
	Aviso("Aten็ใo","Romaneio nao baixado !!",{"Ok"},2)
endif

Return 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGESROM    บAutor  ณMicrosiga           บ Data ณ  05/16/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function FechRom()
Local cRomaneio := ZG_NUMROM
Local nQuant	:= 0 
Local nQtdNse	:= 0
Local aArea		:= GetArea()     
local cMsg		:= ''
// Carrega os dados
// Acessa a tabela de amarracao romaneio X nota fiscal  

If Alltrim(Dtos(ZG_DTBAIX)) <> ""

    Aviso("Aten็ใo","Romaneio ja baixado!!!",{"Ok"},2)
    RestArea(aArea)
    Return	 

Endif

If Alltrim(Dtos(ZG_DTSAID)) <> ""

    Aviso("Aten็ใo","Romaneio ja fechado!!!",{"Ok"},2)
    RestArea(aArea)
    Return	 

Endif

Dbselectarea("SZH")
Dbsetorder(1)
Dbgotop()
If ! Dbseek(xFilial("SZH")+cRomaneio)
    
    Aviso("Aten็ใo","Nใo e possivel fechar o romaneio pois o mesmo nao tem nota fiscal apontada...",{"Ok"},2)
    RestArea(aArea)
    Return	 

Endif

Dbselectarea("SZH")
Dbsetorder(1)
Dbgotop()
If Dbseek(xFilial("SZH")+cRomaneio)

	While ! Eof() .And. ZH_NUMROM == cRomaneio 
        
		// Acessa tabela de itens da nota fiscal
		Dbselectarea("SD2")
		Dbsetorder(3)
		Dbgotop()
		If Dbseek(xFilial("SD2")+SZH->(ZH_NOTA+ZH_SERIE))
		     
			While ! Eof() .And. SZH->(ZH_NOTA+ZH_SERIE) == D2_DOC+D2_SERIE
			 
				If Posicione("SB1",1,xFILIAL("SB1")+SD2->D2_COD,"B1_CONNSE") == "1"
				
					nQuant := D2_QUANT
					
					Dbselectarea("SZF")
					Dbsetorder(4)
					Dbgotop()
					If Dbseek(xFilial("SZF")+SD2->D2_DOC+SD2->D2_SERIE)
		     
						While ! Eof() .And. SD2->D2_DOC+SD2->D2_SERIE == ZF_NF+ZF_SERIE
						 
							If SD2->D2_COD == ZF_PRODUTO
							
								nQtdNse += 1 
								
							Endif
								
							Dbskip()
												
						Enddo	
						
					Endif	
		    		        
				Else

					cMsg	:= 'Fechamento de romaneio.'  + chr(13) + chr(10) + chr(13) + chr(10) 
					cMsg	+= 'Deseja realmente fechar o romaneio ?'
					if !msgyesno(cMsg,"Aten็ใo")
						RestArea(aArea)
						Return
					else
						if !u_val_user()
							msgalert('Senha incorreta ou cancelamento do usuario !')
							RestArea(aArea)
							Return
						endif
					endif
					
				Endif
			    
				If nQuant <> nQtdNse
				               
					//Aviso("Aten็ใo","Nใo e possivel fechar o romaneio. A nota fiscal " + Alltrim(SD2->D2_DOC) + " no item " + Alltrim(SD2->D2_ITEM) + " esta faltando o apontamento de " + Alltrim(Str(nQuant - nQtdNse))+ " numeros de serie...",{"Ok"},2)
					cMsg	:= "Nใo e possivel fechar o romaneio. A nota fiscal " + Alltrim(SD2->D2_DOC) + chr(13) + chr(10) 
					cMsg	+= "no item " + Alltrim(SD2->D2_ITEM) + "esta faltando o apontamento de " + Alltrim(Str(nQuant - nQtdNse))+ chr(13) + chr(10) 
					cMsg	+= "numeros de serie..." + chr(13) + chr(10) + chr(13) + chr(10) 
					cMsg	+= 'Deseja fechar o romaneio ?'
					if !msgyesno(cMsg,"Aten็ใo")
						RestArea(aArea)
						Return    
					else
						cMsg	:= 'Fechamento de romaneio.'  + chr(13) + chr(10) + chr(13) + chr(10) 
						cMsg	+= 'Deseja realmente fechar o romaneio ?'
						if !msgyesno(cMsg,"Aten็ใo")
							RestArea(aArea)
							Return
						else
							if !u_val_user()
								msgalert('Senha incorreta ou cancelamento do usuario !')
								Return
							endif
						endif
					endif
				
				Else
				
					nQtdNse := 0
				
				Endif  
			
				Dbselectarea("SD2")
				Dbskip()
			
			Enddo
		
		Endif
	     
		Dbselectarea("SZH")
		Dbskip()
	
	Enddo
	
Endif

RestArea(aArea)
Reclock("SZG",.F.)
			
	ZG_DTSAID	:= Date()
	ZG_USERLSA	:= Alltrim(Substr(CUSUARIO,7,15))
								
Msunlock()
	
Aviso("Aten็ใo","Romaneio fechado com sucesso!!",{"Ok"},2)	

Return                               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGESROM    บAutor  ณMicrosiga           บ Data ณ  05/16/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function EstBaixa 
             
If Alltrim(Dtos(ZG_DTBAIX)) == ""

    Aviso("Aten็ใo","Romaneio nao esta baixado, nao e possivel estornar a baixa!!!",{"Ok"},2)
    Return	 

Endif

// Efetua o Estorno do fechamento
Reclock("SZG",.F.)
			
	ZG_DTBAIX	:= Ctod("  /  /  ")
	ZG_USERLBA	:= ""
								
Msunlock()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGESROM    บAutor  ณMicrosiga           บ Data ณ  05/16/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function EstFech 
             
If Alltrim(Dtos(ZG_DTBAIX)) <> ""

    Aviso("Aten็ใo","Romaneio baixado, nao e possivel estornar o fechamento!!!",{"Ok"},2)
    Return	 

Endif

If Alltrim(Dtos(ZG_DTSAID)) == ""

    Aviso("Aten็ใo","Romaneio esta aberto, nao e possivel estornar o fechamento!!!",{"Ok"},2)
    Return	 

Endif

// Efetua o Estorno do fechamento
Reclock("SZG",.F.)
			
	ZG_DTSAID	:= Ctod("  /  /  ")
	ZG_USERLSA	:= ""
								
Msunlock()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGESROM    บAutor  ณMicrosiga           บ Data ณ  05/16/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function DeletaSZG
// Declaracao de variavel
Local cRomaneio := ZG_NUMROM
Local aArea		:= GetArea()  

If Alltrim(Dtos(ZG_DTSAID)) <> ""

    Aviso("Aten็ใo","Romaneio esta fechado, nao e possivel excluir o mesmo!!!",{"Ok"},2)
    Return	 

Endif                  

If Aviso("Aten็ใo","Deseja realmente efetuar a exclusใo do romaneio ?",{"Sim","Nao"},2) == 2
     
	Return

Endif

// Acessa tabela de amarracao de romaneio X nota fiscal
DbselectArea("SZH")
Dbsetorder(1)
Dbgotop()
If Dbseek(xFilial("SZH")+cRomaneio)                               
     
	// Percorre todos os dados deste romaneio
	While ! Eof() .And. cRomaneio == ZH_NUMROM
	

		Reclock("SZH",.F.)
					
			Dbdelete()
										
		Msunlock()	
	     
		Dbskip()
	
	Enddo

Endif

// Acessa tabela de numero de seires
DbselectArea("SZF")
Dbgotop()
Dbsetorder(10)
If Dbseek(xFilial("SZF")+cRomaneio) 

	// Percorre todos os dados deste romaneio
	While ! Eof() .And. cRomaneio == ZF_NUMROM

		Reclock("SZF",.F.)
					
			ZF_NF 		:= ""
			ZF_SERIE 	:= ""
			ZF_CLIENTE	:= ""
			ZF_LOJA		:= ""
			ZF_NOME		:= ""
			ZF_EMISSAO	:= Ctod("  /  /  ")															 
			ZF_NUMROM 	:= ""
										
		Msunlock()	
	     
		Dbskip() 
		
		Dbgotop()
		Dbseek(xFilial("SZF")+cRomaneio) 
	
	Enddo

Endif

// Acessa tabela itens da nota fiscal
DbselectArea("SD2")
Dbsetorder(10)
Dbgotop()
If Dbseek(xFilial("SD2")+cRomaneio)

	// Percorre todos os dados deste romaneio
	While ! Eof() .And. cRomaneio == D2_NUMROM

		Reclock("SD2",.F.)
					
			D2_NUMROM	:= ""
			D2_QTDNSE 	:= 0
										
		Msunlock()	
	     
		Dbskip()()
	
	Enddo

Endif

// Acessa a tabela de Romaneio
RestArea(aArea)
Reclock("SZG",.F.)
					
	Dbdelete()
										
Msunlock()	

Return