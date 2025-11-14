#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#Include "AP5MAIL.CH"
#include 'RELPEDCOM.CH'
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = RELPEDCOM 													   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 20/03/2015   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a impressao grafica do pedido compra      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - COMPRAS                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function RELPEDI()
local cPerg			:= "RELPEDCOM2"
LOCAL aPergs		:= {}

// Declaração de variavel
Private aDadosEmp 	:= {}
Private aDadosPed	:= {}
Private aDadosRoda	:= {}
Private oPrn		:= TMSPrinter():New()
Private oFont8   	:= TFont():New("Arial",,7,,.F.,,,,.F.,.F.)
Private oFont8N  	:= TFont():New("Arial",,7,,.T.,,,,.F.,.F.)
Private oFont10   	:= TFont():New("Arial",,10,,.F.,,,,.F.,.F.)
Private oFont10N  	:= TFont():New("Arial",,10,,.T.,,,,.F.,.F.)
Private oFont11   	:= TFont():New("Arial",,11,,.F.,,,,.F.,.F.)
Private oFont11N  	:= TFont():New("Arial",,11,,.T.,,,,.F.,.F.)
Private oFont12   	:= TFont():New("Arial",,12,,.F.,,,,.F.,.F.)
Private oFont12N  	:= TFont():New("Arial",,12,,.T.,,,,.F.,.F.)
Private oFont13   	:= TFont():New("Arial",,11,,.F.,,,,.F.,.F.)
Private oFont13N  	:= TFont():New("Arial",,11,,.T.,,,,.F.,.F.)
Private oFont14   	:= TFont():New("Arial",,12,,.F.,,,,.F.,.F.)
Private oFont14N	:= TFont():New("Arial",,12,,.T.,,,,.F.,.F.) 
Private cFabricante	:= ""
Private cPedAtual	:= "" 
Private nQtdImp		:= 0   
Private lOK			:= .F.                
Private lConectou	:= .F.
Private lEnviado	:= .F.	
Private lDisConectou:= .F.
Private cRecebe		:= Space(100)
Private cAssunto	:= Space(100)
Private cMsgEmail	:= ""
Private cServer		:=	GetMV("MV_RELSERV")
Private cAccount	:=	GetMV("MV_RELACNT")
Private cEnvia		:=	GetMV("MV_RELAUSR")
Private cPassword 	:= 	GetMV("MV_RELAPSW")
Private nCont		:= 0 
Private nLin		:= 0 
Private cFilePath	:= "\Relatorios importacao\"
Private nWidthpage 	:= 2000
Private nHeightpage	:= 1250
Private nULin		:= 0
Private nQtdLin		:= 0  
private nTotDes		:= 0
Private	nTotPro 	:= 0
Private	nTotIcms 	:= 0
Private	nTotPG		:= 0
Private	nTotNF		:= 0
Private nTotIPI		:= 0
Private nDescont	:= 0
private cCond		:= ''
Private aPed		:= {} 
Private aFiles
Private cArqui		:= ""
Private bEnd   	
Private	bBloco
Private cPedido		:= ""
Private nEmail		:= ""
Private nDesc		:= 0
Private cDescri		:= ""
private cTransp		:= ''
private mMemo		:= ''
private nMoeda		:= 0
private cMoeda		:= ''

Aadd(aPergs,{"Idioma de Impressao ?","","","mv_ch1","C",1  ,0,0,"C","","MV_PAR01","Ingles","","","","","Portugues","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Envia e-mail ?"		,"","","mv_ch2","C",1  ,0,0,"C","","MV_PAR02","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Desc. Produto ?"		,"","","mv_ch3","C",1  ,0,0,"C","","MV_PAR03","Cad. do produto","","","","","Pedido de venda","","","","","Produto Ingles","","","","","Ped X For X Obs","","","","","For.X Obs.","","","","","","","",""})
Aadd(aPergs,{"Forma de Envio ?"		,"","","mv_ch4","C",99 ,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Termo Pagto. ?"		,"","","mv_ch5","C",99 ,0,0,"G","","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Cond. Pagto. ?"		,"","","mv_ch6","C",99 ,0,0,"G","","MV_PAR06","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Peso Bruto ?"			,"","","mv_ch7","C",99 ,0,0,"G","","MV_PAR07","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//Aadd(aPergs,{"Ate Loja" 			,"","","mv_ch8","C",2  ,0,0,"G","","MV_PAR08","","","","ZZ","","","","","","","","","","","","","","","","","","","","","","","","",""})

AjustaSx1(cPerg,aPergs) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cPerg,.F.)


// Tela de parametros
If ! (Pergunte(cPerg)) 

     Aviso("Atenção","Operação cancelada pelo operador...",{"Ok"},2) 
     Return	

Endif           

cPedido		:= sc7->C7_NUM
nEmail		:= MV_PAR02
nDesc		:= MV_PAR03

// Armazena dados da empresa
AADD(aDadosEmp,{SM0->M0_NOMECOM,;
				SM0->M0_ENDCOB,;
				SM0->M0_CIDCOB,;
				SM0->M0_ESTCOB,;
				SM0->M0_CEPCOB,;
				SM0->M0_CGC,;
				SM0->M0_INSC,;
				SM0->M0_TEL})

// Acessa tabela de pedidos
DbselectArea("SC7")
Dbsetorder(1)
Dbgotop()
Dbseek(xFilial("SC7")+cPedido)

nMoeda	:= sc7->c7_moeda
cMoeda	:= getmv('MV_MOEDA'+cValToChar(nMoeda))

// Acessa tabela de transportadora
if Type('SC7->C7_TRANSP')#"U"
	DbselectArea("SA4")
	Dbsetorder(1)
	Dbgotop()
	Dbseek(xFilial("SA4")+SC7->C7_TRANSP)
ENDIF

Dbselectarea('SC7')

While !Eof() .And. sc7->C7_NUM == cPedido

	if alltrim(mMemo) # ''
		if Type('SC7->C7_OBSMEMO')#"U"
			mMemo	:= sc7->c7_obsmemo
		ENDIF
	endif
	
	// Acessa tabela de fornecedores
	DbselectArea("SA2")
	Dbsetorder(1)
	Dbgotop()
	If ! (Dbseek(xFilial("SA2")+SC7->C7_FORNECE+SC7->C7_LOJA))
	
		Aviso("Atenção","Fornecedor de codigo " + Alltrim(SC7->C7_FORNECE) + Alltrim(SC7->C7_LOJA) + " encontrado no pedido " + Alltrim(SC7->C7_NUM) + " não encontrado no sistema. Comunique o ADM do sistema...",{"Ok"},2)
		Return
			
	Endif        
	
	aAreaSA2 := GetArea()	
	    
    // Acessa tabela de produtos
	DbselectArea("SB1")
	Dbsetorder(1)
	Dbgotop()
	If ! (Dbseek(xFilial("SB1")+SC7->C7_PRODUTO))

		Aviso("Atenção","Produto de codigo " + Alltrim(SC7->C7_PRODUTO) + " encontrado no pedido " + Alltrim(SC7->C7_NUM) + " não encontrado no sistema. Comunique o ADM do sistema...",{"Ok"},2)	
		Return
			
	Endif 
	
	// Acessa tabela Produto X Fornecedor
	DbselectArea("SA5")
	Dbsetorder(1)
	Dbgotop()
	If ! (Dbseek(xFilial("SA5")+SC7->C7_FORNECE+SC7->C7_LOJA+SC7->C7_PRODUTO))

		//Aviso("Atenção","Produto de codigo " + Alltrim(SC7->C7_PRODUTO) + " encontrado no pedido " + Alltrim(SC7->C7_NUM) + " não vinculado ao fornecedor de codigo " + Alltrim(SC7->C7_FORNECE) + Alltrim(SC7->C7_LOJA) + ". Comunique o ADM do sistema...",{"Ok"},2)	
	
	Else
	
		// Acessa tabela de fabricante
		DbselectArea("SA2")
		Dbsetorder()
		Dbgotop()
		If ! (Dbseek(xFilial("SA2")+SA5->A5_FABR+SA5->A5_FALOJA))
		
			//Aviso("Atenção","Fabricante de codigo " + Alltrim(SA5->A5_FABR) + Alltrim(SA5->A5_FALOJA) + " não encontrado no sistema. Comunique o ADM do sistema...",{"Ok"},2)
				
		Else
		
			cFabricante := A2_NOME
		
		Endif

		// Retorna a area da tabela SA2
		RestArea(aAreaSA2)
	
	Endif
    
	do case
	    case nDesc == 1
	    	cDescri := SB1->B1_DESC
    	case nDesc == 2
	    	cDescri := SC7->C7_DESCRI
    	case nDesc == 3
	    	//cDescri := Alltrim(POSICIONE("SA5",1,xFILIAL("SA5")+SA2->A2_COD+SA2->A2_LOJA+SC7->C7_PRODUTO,"A5_CODPRF")) + " - "
	    	//cDescri += Alltrim(POSICIONE("SA5",1,xFILIAL("SA5")+SA2->A2_COD+SA2->A2_LOJA+SC7->C7_PRODUTO,"A5_DESREF"))
	    	//cDescri := alltrim(strtran(strtran(E_MSMM(SB1->B1_YDESC_I,36),chr(10),''),chr(13),''))
	    	if !empty(SB1->B1_YDESC_I)	// descrição em ingles do produto para inportação
	    		cDescri := alltrim(SB1->B1_YDESC_I)
	    	else
	    		cDescri := alltrim(SB1->B1_DESC)
	    	endif
    	case nDesc == 4
	    	cDescri := SC7->C7_DESCRI + " - "
	    	cDescri += Alltrim(POSICIONE("SA5",1,xFILIAL("SA5")+SA2->A2_COD+SA2->A2_LOJA+SC7->C7_PRODUTO,"A5_CODPRF")) + " - "
	    	cDescri += Alltrim(POSICIONE("SA5",1,xFILIAL("SA5")+SA2->A2_COD+SA2->A2_LOJA+SC7->C7_PRODUTO,"A5_DESREF")) + " - "
	  	    cDescri += SC7->C7_OBS
    	case nDesc == 5
	    	cDescri := Alltrim(POSICIONE("SA5",1,xFILIAL("SA5")+SA2->A2_COD+SA2->A2_LOJA+SC7->C7_PRODUTO,"A5_CODPRF")) + " - "
	    	cDescri += Alltrim(POSICIONE("SA5",1,xFILIAL("SA5")+SA2->A2_COD+SA2->A2_LOJA+SC7->C7_PRODUTO,"A5_DESREF")) + " - "
	  	    cDescri += SC7->C7_OBS			
	Endcase
	
	AADD(aDadosPed,{SC7->C7_NUM,;		// 01 Numero do pedido
					SC7->C7_EMISSAO,;	// 02 Emissão do pedido	
					SA2->A2_COD,;		// 03 Codigo do fornecedor
					SA2->A2_NOME,;		// 04 Nome do fornecedor
					SC7->C7_CONTATO,;	// 05 Contato do pedido
					SA2->A2_END,;		// 06 Endereço do fornecedor
					SA2->A2_EMAIL,;     // 07 Email do fornecedor
					SA2->A2_CEP,;       // 08 Cep do fornecedor
					SA2->A2_MUN,;       // 09 Cidade do fornecedor
					SA2->A2_TEL,;       // 10 Telefone do fornecedor 
					SA2->A2_CGC,;       // 11 CGC do fornecedor
					SA2->A2_FAX,;       // 12 FAX do fornecedor
                    SM0->M0_ENDENT,;	// 13 Endereço de entrega
                    SM0->M0_CIDENT,;    // 14 Cidade de entrega
                    SM0->M0_ESTENT,;    // 15 Estado de entrega
                    SM0->M0_CEPENT,;    // 16 Cep de entrega
                    SC7->C7_ITEM,;		// 17 Item do pedido
                    SC7->C7_QUANT,;     // 18 Qunatidade
                    SC7->C7_PRODUTO,;   // 19 Produto
                    SC7->C7_UM,;        // 20 Unidade de medida
                    cDescri,;      		// 21 Descrição
                    cFabricante,;       // 22 Fabricante
                    SC7->C7_PRECO,;     // 23 Preco unitario
                    SC7->C7_TOTAL,;     // 24 Total Mercadoria
                    SC7->C7_PICM,;      // 25 % ICM
                    SC7->C7_VALICM,;    // 26 Vlr ICM
                    SC7->C7_IPI,;       // 27 % IPI
                    SC7->C7_VALIPI,;    // 28 Vlr IPI
                    SC7->C7_TOTAL+SC7->C7_VALIPI,;	// 29 Total Pedido
                    SC7->C7_DATPRF,;	// 30 Data Entrega
                    SC7->C7_VLDESC,;	// 31 Desconto
                    POSICIONE("SE4",1,XFILIAL("SE4")+SC7->C7_COND,"E4_DESCRI"),;	// 32 Condição de pagamento
                    sc7->(c7_despesa+c7_seguro)})	// 33 outras despesas
                    
	DbselectArea("SC7")
	Dbskip()
                    
Enddo

// Impressão do relatorio
For nCont := 1 To Len(aDadosPed)
                
    // Identifica se e o mesmo pedido 
	If cPedAtual <> aDadosPed[nCont,1]
    
    	// Grava o pedido
    	AADD(aPed,aDadosPed[nCont,1])
                                        
		If cPedAtual <> ""

			// Chamada da rotina que imprime o Rodape
			ImpRodape()		
			
			//Gera arquivos JPEG na Pasta \Protheus_data\Imagens\Relatorio
			oPrn:SaveAllAsJpeg(cFilePath+aDadosPed[nCont-1,1],nWidthpage,nHeightpage,200)
	
		Endif 
	               
		// Grava o pedido atual
		cPedAtual := aDadosPed[nCont,1] 

		// Chamada da rotina que imprime o cabecalho
		ImpCabec(1)
	
	Endif
        
	ImpItens()     
	
	nTotPro 	+= aDadosPed[nCont,24] 
	nTotIcms 	+= aDadosPed[nCont,26]  
	nTotPG		+= aDadosPed[nCont,29] 
	nTotNF		+= aDadosPed[nCont,29]
	nDescont	+= aDadosPed[nCont,31]
	nTotIPI		+= aDadosPed[nCont,28]
	nTotDes		+= aDadosPed[nCont,33]
	
	cCond		:= Alltrim(aDadosPed[nCont,32])

Next

// Chamada da rotina que imprime o Rodape
ImpRodape()

//Gera arquivos JPEG na Pasta \Protheus_data\Imagens\Relatorio
oPrn:SaveAllAsJpeg(cFilePath+aDadosPed[nCont-1][1],nWidthpage,nHeightpage,200)

// Visualização da pagina
oPrn:Preview()  

// Enviar email
If nEmail == 1
            
	// Carrega diretorio
	aFiles	:= Directory(cFilePath + "*.jpg") 

	For nCont := 1 To Len(aPed)
	
		For nJ := 1 To Len(aFiles)
		
			If SubStr(aFiles[nJ][1],1,6) == aPed[nCont] 
		         
				If cArqui == "" 
				
					cArqui := cFilePath + aFiles[nJ,1] 
					
				Else
				
					cArqui := cArqui + ", " + cFilePath + aFiles[nJ,1] 
				
				Endif	
		
		    Endif
		
		Next 
		
		Email()                                      
				
	Next
	                     
Endif
				                                      
Return 

Static Function Email

cAssunto := "Pedido de compra de numero " + aPed[nCont] + Space(100)
                       
@ 000,000 TO 332,443 DIALOG oDLG01 TITLE "Enviando pedido " + aPed[nCont] + " via E-mail"

@ 005,005 SAY OemToAnsi("Para: ") 	OBJECT oLABEL1
@ 005,030 GET cRecebe				OBJECT oGET1
@ 020,005 SAY OemToAnsi("Assunto:")	OBJECT oLABEL2
@ 020,030 GET cAssunto				OBJECT oGET2
		
@ 035,005 SAY OemToAnsi("Mensagem")	OBJECT oLABEL3
@ 045,005 GET cMsgEmail	SIZE 213,100 MEMO	OBJECT oMEMO1
		
@ 150,150 Button OemToAnsi("_Enviar") Size 30,13 Action  EnvMAIL()
@ 150,188 Button OemToAnsi("_Cancelar") Size 30,13 Action  Close(oDLG01)
		
Activate Dialog oDLG01 CENTERED

Return   

Static Function EnvMAIL

//Processo para Conectar no servidor de e-mail
bEnd   := .F.
bBloco := { |bEnd| ConectaServ() }
MsAguarde(bBloco,"Aguarde","Conectando no Servidor de E-mail...",.F.) 
		
//Processo para Enviar o E-mail
bEnd   	:= .F.
bBloco 	:= { |bEnd| EnviaAnexo() }
MsAguarde(bBloco,"Aguarde","Enviando o E-mail...",.F.) 
cRecebe := Space(100)

//Processo para Desconctar do servidor de e-mail
If lConectou
	
	DISCONNECT SMTP SERVER Result lDisConectou
	
	If !lDisConectou
	
		Aviso("Atenção","Erro ao disconectar do Servidor de e-mail - " + cServer,{"Ok"},2)
	
	EndIf
	
EndIf

Return 

Static Function Enviaanexo()
// Atualiza variavel
lEnviado := .F. 
     
// Autenticação
lOK := mailauth(cAccount,cPassword)

If !lOk
	Aviso("Atenção","Nao foi possivel autenticar no Servidor de Email!",{"Ok"},2)
	Return
EndIf

// Criação de email
SEND MAIL FROM cEnvia TO cRecebe SUBJECT cAssunto BODY cMsgEmail ATTACHMENT cArqui RESULT lEnviado
	             
// Verifica envio	
If lEnviado
	                                                                                     
	Aviso("Atenção","Mensagem enviada com sucesso!!!",{"Ok"},2)
	
Else
	
	cMsgErro := " "
	GET MAIL ERROR cMsgErro
	Iif(!Empty(cMsgErro),Aviso("Atenção",cMsgErro,{"Ok"},2),)

Endif

Return
 
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = ConectaServ												   ±±
±± Autor = Leandro Souza                                                   ±±
±± Data = 12/08/09   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a conecta ao servidor de email            ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Microboard - COMPRAS                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/    
Static Function ConectaServ()
//Conecta com o servidor de e-mail
CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lConectou

If !lConectou

	Aviso("Atenção","Erro na conecção com Servidor " + cServer,{"Ok"},2)
	
Endif

Return 

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = IMPRODAPE 													   ±±
±± Autor = Leandro Souza                                                   ±±
±± Data = 12/08/09   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a impressao grafica do rodape             ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Microboard - COMPRAS                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/    
Static Function ImpRodape

	If nQtdLin >= 18  

		If nCont > Len(aDadosPed)

			nCont -= 1
		
		Endif
		
		// Chamada da rotina que imprime o cabecalho
		ImpCabec(2)     
	
	Endif	
    
	oPrn:Say ((nULin+50),0050,if(mv_par01==1,STR0066,STR0067) + ALLTRIM(SA4->A4_NOME),oFont14N)
	
	oPrn:Say ((nULin+100),0050,if(mv_par01==1,STR0039,STR0040)+" (" + sa4->a4_ddd + ') ' + alltrim(sa4->a4_tel),oFont14N)
		
	oPrn:Say ((nULin+50),1900,if(mv_par01==1,STR0068,STR0069),oFont14N)
	oPrn:Say ((nULin+50),2800,alltrim(mv_par04),oFont14,,,,1)

	oPrn:Say ((nULin+100),1900,if(mv_par01==1,STR0070,STR0071),oFont14N)	
	oPrn:Say ((nULin+100),2800,alltrim(mv_par05),oFont14,,,,1)

	oPrn:Say ((nULin+150),1900,if(mv_par01==1,STR0072,STR0073),oFont14N)
	oPrn:Say ((nULin+150),2800,alltrim(mv_par06),oFont14,,,,1)
	
	oPrn:Say ((nULin+200),1900,if(mv_par01==1,STR0074,STR0075),oFont14N)
	oPrn:Say ((nULin+200),2800,alltrim(mv_par07),oFont14,,,,1)
	
	oPrn:Say ((nULin+250),1900,if(mv_par01==1,STR0084,STR0085),oFont14N)
	oPrn:Say ((nULin+250),2800,Transform(nTotDes,"@E 999,999,999.99"),oFont14,,,,1)

	oPrn:Say ((nULin+300),1900,if(mv_par01==1,STR0076,STR0077),oFont14N)
	oPrn:Say ((nULin+300),2800,Transform(nTotPro,"@E 999,999,999.99"),oFont14,,,,1)

	oPrn:Say ((nULin+350),1900,if(mv_par01==1,STR0078,STR0079),oFont14N)	
	oPrn:Say ((nULin+350),2800,Transform(nTotNf+nTotDes,"@E 999,999,999.99"),oFont14,,,,1)

	oPrn:Say ((nULin+400),1900,if(mv_par01==1,STR0080,STR0081),oFont14N)
	oPrn:Say ((nULin+400),2800,cCond,oFont14,,,,1)
	
	oPrn:Say ((nULin+450),1900,if(mv_par01==1,STR0082,STR0083) ,oFont14N)
	oPrn:Say ((nULin+450),2800,cMoeda,oFont14,,,,1)

	nTotDes		:= 0
	nTotPro 	:= 0
	nTotIcms 	:= 0
	nTotPG		:= 0
	nTotNF		:= 0
	nTotIPI		:= 0
	nDescont	:= 0

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = IMPITENS 													   ±±
±± Autor = Leandro Souza                                                   ±±
±± Data = 12/08/09   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a impressao grafica dos Itens             ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Microboard - COMPRAS                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/    
Static Function ImpItens

// Impressão dos Itens  

If nQtdLin == 22

	// Chamada da rotina que imprime o cabecalho
	ImpCabec(1)

Endif 

oPrn:Say (nLin,0070,Alltrim(aDadosPed[nCont][17]),oFont8)
oPrn:Say (nLin,0330,Alltrim(Transform(aDadosPed[nCont][18],"@E 999999999.99")),oFont8,,,,1)
oPrn:Say (nLin,0370,Alltrim(aDadosPed[nCont][19]),oFont8)
oPrn:Say (nLin,0650,Alltrim(aDadosPed[nCont][20]),oFont8)
oPrn:Say (nLin,0720,SubStr(Alltrim(aDadosPed[nCont][21]),1,25),oFont8)
if mv_par01 # 1 	// 1 = Ingles, 2 = Portugues
	oPrn:Say (nLin,1270,SubStr(Alltrim(aDadosPed[nCont][22]),1,13),oFont8)
	oPrn:Say (nLin,1790,Alltrim(Transform(aDadosPed[nCont][23],"@E 999,999,999.99999")),oFont8,,,,1)
	oPrn:Say (nLin,2090,Alltrim(Transform(aDadosPed[nCont][24],"@E 999,999,999.99")),oFont8,,,,1)
	oPrn:Say (nLin,2120,Alltrim(Transform(aDadosPed[nCont][25],"@E 99.99")) + " %",oFont8)
	oPrn:Say (nLin,2530,Alltrim(Transform(aDadosPed[nCont][26],"@E 999,999,999.99")),oFont8,,,,1)
	oPrn:Say (nLin,2570,Alltrim(Transform(aDadosPed[nCont][27],"@E 99.99")) + " %",oFont8)
	oPrn:Say (nLin,2930,Alltrim(Transform(aDadosPed[nCont][28],"@E 999,999,999.99")),oFont8,,,,1)
else
	oPrn:Say (nLin,2090,SubStr(Alltrim(aDadosPed[nCont][22]),1,13),oFont8)
	oPrn:Say (nLin,2530,Alltrim(Transform(aDadosPed[nCont][23],"@E 999,999,999.99999")),oFont8,,,,1)
	oPrn:Say (nLin,2930,Alltrim(Transform(aDadosPed[nCont][24],"@E 999,999,999.99")),oFont8,,,,1)
endif
oPrn:Say (nLin,3180,Alltrim(Transform(aDadosPed[nCont][29],"@E 999,999,999.99")),oFont8,,,,1)
oPrn:Say (nLin,3220,Dtoc(aDadosPed[nCont][30]),oFont8)  

If Len(Alltrim(aDadosPed[nCont][21])) > 25
                
	If 	nQtdLin == 21
	
		// Chamada da rotina que imprime o cabecalho
		ImpCabec(2)	
	
	Endif

	nLin += 50 
	oPrn:Say (nLin,0720,SubStr(Alltrim(aDadosPed[nCont][21]),26,Len(Alltrim(aDadosPed[nCont][21]))),oFont8)
                  
	nULin += 50

	if mv_par01 # 1 	// 1 = Ingles, 2 = Portugues
		// Coluna de linha 06 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,1250,nULin,1250)
		// Coluna de linha 07 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,1500,nULin,1500)
		// Coluna de linha 08 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,1800,nULin,1800)
		// Coluna de linha 09 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,2100,nULin,2100)
		// Coluna de linha 10 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,2250,nULin,2250)
		// Coluna de linha 11 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,2550,nULin,2550)
		// Coluna de linha 12 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,2700,nULin,2700)
		// Coluna de linha 13 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,2950,nULin,2950)
		// Coluna de linha 13 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,3200,nULin,3200)
		// Impressao de linha 02 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin,1250,nULin,3400)
	else
		// Coluna de linha 10 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,2050,nULin,2050)
		// Coluna de linha 11 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,2300,nULin,2300)
		// Coluna de linha 12 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,2650,nULin,2650)
		// Coluna de linha 13 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,2950,nULin,2950)
		// Coluna de linha 13 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin-50,3200,nULin,3200)
		// Impressao de linha 02 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(nULin,2050,nULin,3400)	
	endif	  		              
		
	// Coluna de linha 01 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,0050,nULin+50,0050)
	
	// Coluna de linha 02 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,0150,nULin+50,0150)
	
	// Coluna de linha 03 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,0350,nULin+50,0350)
	
	// Coluna de linha 04 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,0630,nULin+50,0630)
	
	// Coluna de linh 05 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,0700,nULin+50,0700)
	
	// Coluna de linha 15 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,3400,nULin+50,3400)
	
		// Impressao de linha 02 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin+50,0050,nULin+50,3400)	
	
	nULin += 50
	nLin += 50
	nQtdLin += 2
	
Else

	nULin += 50

	// Coluna de linha 01 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,0050,nULin,0050)
	
	// Coluna de linha 02 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,0150,nULin,0150)
	
	// Coluna de linha 03 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,0350,nULin,0350)
	
	// Coluna de linha 04 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,0625,nULin,0625)
	
	// Coluna de linh 05 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,0700,nULin,0700)
	
	// Coluna de linha 06 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,1250,nULin,1250)
	
	// Coluna de linha 07 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,1500,nULin,1500)
	
	// Coluna de linha 08 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,1800,nULin,1800)
	
	// Coluna de linha 09 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,2100,nULin,2100)
	
	// Coluna de linha 10 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,2250,nULin,2250)                     
	
	// Coluna de linha 11 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,2550,nULin,2550)                       
	
	// Coluna de linha 12 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,2700,nULin,2700)                                            
	
	// Coluna de linha 13 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,2950,nULin,2950)                                              
	
	// Coluna de linha 13 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,3200,nULin,3200)                                              
	  
	// Coluna de linha 15 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin-50,3400,nULin,3400)
	
		// Impressao de linha 02 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(nULin,0050,nULin,3400)	
	
	nLin += 50
	nQtdLin += 1

Endif

Return 


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = IMPCABEC 													   ±±
±± Autor = Leandro Souza                                                   ±±
±± Data = 12/08/09   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a impressao grafica do cabecalho          ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Microboard - COMPRAS                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function IMPCABEC(nCh)
local nLinhas	:= 0
local nPosCTRL	:= 0
local nPosSpace := 0
local nPosIni	:= 0
local nTamObs	:= 0
local nLin2		:= 0
local cDia		:= ''
local cMes		:= ''
local cAno		:= ''

oPrn:SetLandscape() // ou SetPortrait()

// Impressão do cabecalho 
// Criacao da pagina
oPrn:EndPage()
oPrn:SetPaperSize(9) 

// Quadro 01
// Coluna
// Coluna de linha 01 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0050,0050,0300,0050)

// Coluna de linha 02 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0050,0850,0300,0850)

// Coluna de linha 02 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0050,2550,0300,2550)

// Coluna de linha 02 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0050,3000,0300,3000)

// Coluna de linha 07 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0050,3400,0300,3400)

// Linha
// Impressao de linha 01 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0050,0050,0050,3400)

// Impressao de linha 02 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0150,2550,0150,3400)

// Impressao de linha 03 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0300,0050,0300,3400)
                                           
// Figura
// Impressao de logo da empresa
oPrn:SayBitmap(0100,0160,"Logo_nitere.bmp",590,165)

// Texto 
oPrn:Say (0075,1020,Padc(Upper(Alltrim(aDadosEmp[1][01])),68,""),oFont14N)                                            

oPrn:Say (0125,0900,Padc(Upper(Alltrim(aDadosEmp[1][02]) + if(mv_par01==1,STR0001,STR0002) + Alltrim(aDadosEmp[1][03]) + " - " + Alltrim(aDadosEmp[1][04]) + if(mv_par01==1,STR0003,STR0004) +  Alltrim(aDadosEmp[1][05])),68,""),oFont14N)                                            
                                            
oPrn:Say (0175,1090,Padc(Upper("C.N.P.J.: " + Alltrim(aDadosEmp[1][06]) + "  /  I.E.: " + Alltrim(aDadosEmp[1][07])),68,"") ,oFont14N)                                            

oPrn:Say (0225,1100,Padc(Upper(if(mv_par01==1,STR0005,STR0006)+"+55 35 3471-0500  /  (35)3622-8504"),68,""),oFont14N) 

oPrn:Say (0075,2580,if(mv_par01==1,STR0007,STR0008),oFont14N) 

oPrn:Say (0075,3140,IF(MV_PAR01==1,STR0009,STR0010),oFont14N) 

oPrn:Say (0200,2700,aDadosPed[nCont][1],oFont14N) 

//oPrn:Say (0200,3120,Dtoc(aDadosPed[nCont][2]),oFont14N) 
cDia	:= substr(Dtos(aDadosPed[nCont][2]),7,2)
cMes	:= substr(Dtos(aDadosPed[nCont][2]),5,2)
cAno	:= substr(Dtos(aDadosPed[nCont][2]),1,4)

oPrn:Say (0200,3120,cMes+'-'+cDia+'-'+cAno,oFont14N)
                     
// Quadro 02
// Coluna
// Coluna de linha 01 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0350,0050,0690,0050)
                      
// Coluna de linha 02 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0350,0450,0690,0450)

// Coluna de linha 03 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0350,1800,0690,1800)                     

// Coluna de linha 04 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0350,2100,0690,2100)

// Coluna de linha 04 - (Linha,Coluna,Linha,Coluna)
//oPrn:Line(0350,3000,0690,3000)

// Coluna de linha 04 - (Linha,Coluna,Linha,Coluna)
//oPrn:Line(0435,3200,0690,3200)

// Coluna de linha 07 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0350,3400,0690,3400)
         
// Linha
// Impressao de linha 01 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0350,0050,0350,3400)
                        
// Impressao de linha 02 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0435,0450,0435,3400)

// Impressao de linha 03 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0520,0450,0520,3400)

// Impressao de linha 04 - (Linha,Coluna,Linha,Coluna)
//oPrn:Line(0605,0850,0605,3000)
oPrn:Line(0605,0450,0605,3400)

// Impressao de linha 05 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0690,0050,0690,3400)

// Texto
oPrn:Say (0375,0100,IF(MV_PAR01==1,STR0011,STR0012),oFont14N) 

oPrn:Say (0375,1850,IF(MV_PAR01==1,STR0013,STR0014),oFont14N) 

//oPrn:Say (0375,3100,"DESTINY",oFont14N)

oPrn:Say (0460,0100,IF(MV_PAR01==1,STR0015,STR0016),oFont14N) 

oPrn:Say (0460,1850,STR0017,oFont14N) 

oPrn:Say (0545,0100,IF(MV_PAR01==1,STR0018,STR0019),oFont14N) 

oPrn:Say (0545,1850,IF(MV_PAR01==1,STR0020,STR0021),oFont14N)

//oPrn:Say (0630,0100,"CNPJ/I.E.:",oFont14N)

oPrn:Say (0630,1850,STR0022,oFont14N)

                    
// Fornecedor
oPrn:Say (0375,0500,Alltrim(aDadosPed[nCont][03]) + " - " + SubStr(Alltrim(aDadosPed[nCont][04]),1,26) ,oFont14)
             
// Contato
oPrn:Say (0375,2150,Alltrim(aDadosPed[nCont][05]),oFont14)
          
// Endereço
oPrn:Say (0460,0500,SubStr(Alltrim(aDadosPed[nCont][06]),1,50),oFont14)                                         
           
// Email
oPrn:Say (0460,2150,Alltrim(aDadosPed[nCont][07]),oFont14)
        
// Cidade
oPrn:Say (0545,0500,Alltrim(aDadosPed[nCont][08]) + " / " + Alltrim(aDadosPed[nCont][09]) ,oFont14)             
         
// Fone
oPrn:Say (0545,2150,Alltrim(aDadosPed[nCont][10]),oFont14)
       
// CGC
oPrn:Say (0630,0500,Alltrim(aDadosPed[nCont][11]),oFont14)                                                      
      
// Fax
oPrn:Say (0630,2150,Alltrim(aDadosPed[nCont][12]),oFont14)

                    

// Quadro 03
// Coluna
// Coluna de linha 01 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0740,0050,1080,0050)
  
// Coluna de linha 02 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0740,1590,1080,1590)

// Coluna de linha 03 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0740,2350,1080,2350)

// Coluna de linha 04 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0740,3400,1080,3400)

// Linha                                    
// Impressao de linha 01 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0740,0050,0740,3400)

// Impressao de linha 02 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(0840,1590,0840,3400)

// Impressao de linha 03 - (Linha,Coluna,Linha,Coluna)
oPrn:Line(1080,0050,1080,3400)

// Texto
oPrn:Say (0790,0100,IF(MV_PAR01==1,STR0023,STR0024),oFont13)

oPrn:Say (0840,0100,IF(MV_PAR01==1,STR0025,STR0026),oFont13)                  

oPrn:Say (0890,0100,if(mv_par01==1,STR0027,STR0028),oFont13)

oPrn:Say (0940,0100,if(mv_par01==1,STR0029,STR0030),oFont13)
                                                                                          
oPrn:Say (0990,0100,if(mv_par01==1,STR0031,STR0032),oFont13)

oPrn:Say (0770,1640,if(mv_par01==1,STR0033,STR0034),oFont14N)

oPrn:Say (0860,1640,Upper(Alltrim(aDadosPed[nCont][13])),oFont13)                  

oPrn:Say (0910,1640,Upper(if(mv_par01==1,STR0001,STR0002) + Alltrim(aDadosPed[nCont][14]) + " - " + Alltrim(aDadosPed[nCont][15]) + if(mv_par01==1,STR0035,STR0036)) ,oFont13)

oPrn:Say (0960,1640,Upper(if(mv_par01==1,STR0037,STR0038) + Alltrim(aDadosPed[nCont][16])) ,oFont13)

oPrn:Say (1010,1640,Upper(if(mv_par01==1,STR0039,STR0040)+"(35)3622-8474/(35)3622-8504"),oFont13)

oPrn:Say (0770,2400,if(mv_par01==1,STR0041,STR0042),oFont14N)

//
//  Impressao do campo de observacao do pedido
//
nTamObs	:= 60
nLinhas := MLCOUNT(mMemo,nTamObs)
nLin2	:= 100
nPosIni	:= 1
for t:= 1 to nLinhas

 	nPosCTRL := AT(chr(13),SUBSTR(mMemo,nPosIni,nTamObs))
 	If nPosCTRL < nTamObs .and. nPosCTRL > 0
 		oPrn:Say (0770 + nLin2,2400, UPPER(SUBSTR(mMemo,nPosIni,nPosCTRL)), oFont10)
		nPosIni += nPosCTRL + 1
		nLin2 += 50
		Loop
	EndIf
	nPosSpace := RAT(chr(32),SUBSTR(mMemo,(t+(nTamObs*(t-1))),nTamObs))
	If nPosSpace < Len(SUBSTR(mMemo,(t+(nTamObs*(t-1))),nTamObs)) .and. substr(mMemo,(t+(nTamObs*(t-1)))+60,1) <> chr(32)
		oPrn:Say (0770 + nLin2,2400,UPPER(SUBSTR(mMemo,nPosIni,nPosSpace)) , oFont10)
		nPosIni += nPosSpace
	Else
		oPrn:Say (0770 + nLin2,2400, UPPER(SUBSTR(mMemo,nPosIni,nTamObs)), oFont10)
		nPosIni += nTamObs
	EndIf
	nLin2 += 50
	
next

If nCh == 1 

	// Quadro 04
	// Coluna
	// Coluna de linha 01 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(1130,0050,1220,0050)
	// Coluna de linha 02 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(1130,0150,1220,0150)
	// Coluna de linha 03 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(1130,0350,1220,0350)
	// Coluna de linha 04 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(1130,0625,1220,0625)
	// Coluna de linh 05 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(1130,0700,1220,0700)
	if mv_par01 # 1
		// Coluna de linha 06 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(1130,1250,1220,1250)
		// Coluna de linha 07 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(1130,1500,1220,1500)
		// Coluna de linha 08 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(1130,1800,1220,1800)
		// Coluna de linha 09 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(1130,2100,1220,2100)
		// Coluna de linha 10 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(1130,2250,1220,2250)
		// Coluna de linha 11 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(1130,2550,1220,2550)
		// Coluna de linha 12 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(1130,2700,1220,2700)
	else
		// Coluna de linha 10 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(1130,2050,1220,2050)
		// Coluna de linha 11 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(1130,2300,1220,2300)
		// Coluna de linha 12 - (Linha,Coluna,Linha,Coluna)
		oPrn:Line(1130,2650,1220,2650)
	endif
	// Coluna de linha 13 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(1130,2950,1220,2950)
	// Coluna de linha 13 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(1130,3200,1220,3200)
	// Coluna de linha 15 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(1130,3400,1220,3400)
	
	// Linha                                    
	// Impressao de linha 01 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(1130,0050,1130,3400)
	
	// Impressao de linha 02 - (Linha,Coluna,Linha,Coluna)
	oPrn:Line(1220,0050,1220,3400)
	
	// Teste
	oPrn:Say (1155,0070,if(mv_par01==1,STR0043,STR0044),oFont10N)
	oPrn:Say (1155,0170,if(mv_par01==1,STR0045,STR0046),oFont10N)
	oPrn:Say (1155,0370,if(mv_par01==1,STR0047,STR0048),oFont10N)
	oPrn:Say (1155,0630,STR0049,oFont10N)
	oPrn:Say (1155,0720,if(mv_par01==1,STR0050,STR0051),oFont10N)
	if mv_par01 # 1
		oPrn:Say (1155,1270,if(mv_par01==1,STR0052,STR0053),oFont10N)
		oPrn:Say (1155,1520,if(mv_par01==1,STR0054,STR0055),oFont10N)
		oPrn:Say (1155,1820,if(mv_par01==1,STR0056,STR0057),oFont10N)
		oPrn:Say (1155,2120,STR0058,oFont10N)
		oPrn:Say (1155,2270,STR0059,oFont10N)
		oPrn:Say (1155,2570,STR0060,oFont10N)
		oPrn:Say (1155,2720,STR0061,oFont10N)
	else
		oPrn:Say (1155,2070,STR0052,oFont10N)
		oPrn:Say (1155,2320,STR0054,oFont10N)
		oPrn:Say (1155,2670,STR0056,oFont10N)	
	endif
	oPrn:Say (1155,2970,if(mv_par01==1,STR0062,STR0063),oFont10N)
	oPrn:Say (1155,3220,if(mv_par01==1,STR0064,STR0065),oFont10N)
	      
	nLin 	:= 1230
	nULin   := 1220 
	nQtdLin	:= 0
	
Else

	nULin   := 1080

Endif
	
Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSx1    ³ Autor ³ Microsiga            	³ Data ³ 13/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica/cria SX1 a partir de matriz para verificacao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                    	  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1(cPerg, aPergs)

Local _sAlias	:= Alias()
Local aCposSX1	:= {}
Local nX 		:= 0
Local lAltera	:= .F.
Local nCondicao
Local cKey		:= ""
Local nJ			:= 0

aCposSX1:={"X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO",;
			"X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID",;
			"X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01",;
			"X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02",;
			"X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03",;
			"X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04",;
			"X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05",;
			"X1_F3", "X1_GRPSXG", "X1_PYME","X1_HELP" }

dbSelectArea("SX1")
dbSetOrder(1)
For nX:=1 to Len(aPergs)
	lAltera := .F.
	If MsSeek(cPerg+Right(aPergs[nX][11], 2))
		If (ValType(aPergs[nX][Len(aPergs[nx])]) = "B" .And.;
			 Eval(aPergs[nX][Len(aPergs[nx])], aPergs[nX] ))
			aPergs[nX] := ASize(aPergs[nX], Len(aPergs[nX]) - 1)
			lAltera := .T.
		Endif
	Endif
	
	If ! lAltera .And. Found() .And. X1_TIPO <> aPergs[nX][5]	
 		lAltera := .T.		// Garanto que o tipo da pergunta esteja correto
 	Endif	
	
	If ! Found() .Or. lAltera
		RecLock("SX1",If(lAltera, .F., .T.))
		Replace X1_GRUPO with cPerg
		Replace X1_ORDEM with Right(aPergs[nX][11], 2)
		For nj:=1 to Len(aCposSX1)
			If 	Len(aPergs[nX]) >= nJ .And. aPergs[nX][nJ] <> Nil .And.;
				FieldPos(AllTrim(aCposSX1[nJ])) > 0
				Replace &(AllTrim(aCposSX1[nJ])) With aPergs[nx][nj]
			Endif
		Next nj
		MsUnlock()
		cKey := "P."+AllTrim(X1_GRUPO)+AllTrim(X1_ORDEM)+"."

		If ValType(aPergs[nx][Len(aPergs[nx])]) = "A"
			aHelpSpa := aPergs[nx][Len(aPergs[nx])]
		Else
			aHelpSpa := {}
		Endif
		
		If ValType(aPergs[nx][Len(aPergs[nx])-1]) = "A"
			aHelpEng := aPergs[nx][Len(aPergs[nx])-1]
		Else
			aHelpEng := {}
		Endif

		If ValType(aPergs[nx][Len(aPergs[nx])-2]) = "A"
			aHelpPor := aPergs[nx][Len(aPergs[nx])-2]
		Else
			aHelpPor := {}
		Endif

		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	Endif
Next

return