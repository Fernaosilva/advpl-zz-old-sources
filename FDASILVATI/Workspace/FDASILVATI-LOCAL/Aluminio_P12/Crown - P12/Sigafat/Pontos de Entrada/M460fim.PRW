#include "rwmake.ch"
 
/*/
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNÇÃO....: M460FIM  | AUTOR.: Fran Consultoria             |DATA.: 09/11/04  ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRIÇÃO.: Ponto de Entrada no final da geração da NF Saida                  ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ÙLTIMAS ALTERAÇÕES                                 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRIÇÃO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||21/03/05||Marcos César||Programa originalmente criado pela Fran, mas não está  ||
||        ||            ||contemplando as operações necessarias. Refiz a maioria ||
||        ||            ||das operações.                                         ||
||23/11/05||Felipe      ||Atualizacao de campos no SDB para ser possivel estornar||
||        ||            ||todos os mov. gerados no caso de exc. nf de consignado ||
||13/04/06||Felipe      ||Quando F4_NFRET estiver em branco nao atualiza al 51/52||
||19/04/06||Felipe      ||Nao ira gerar mais movimentacoes no armzaem 52 conf.   ||
||03/04/07||Luis Alberto||Utilizar o MSEXECAUTO de mata265 para efetuar  o       ||
||        ||            ||enderecamento do almox. de deposito fechado.           ||
||        ||            ||Chamado 34.343                                         ||
||16/05/07||Luis Alberto||Utilizar conta do produto na mov.interna ao inves de   ||
||        ||            ||forcar a conta '1160216'                               ||
||25/06/07||Marion      ||Projeto CEMA - ALteracao de Serie da NFS e cod.cliente ||
||17/07/07||Marion      ||Projeto CEMA - ALteracao de empresa/filial             ||
||01/10/07||Luiz Cesar  ||Gravacao da Placa do veiculo e calculo do volume,      ||
||        ||            ||peso liquido e peso bruto                              ||
||13/03/08||Luiz Cesar  ||Projeto Deposito-Fechado gravacao do Almoxarifado      ||
||        ||            ||de Poder de Terceiros conforme o item no SD2           ||
||30/01/08||Alexandre   ||Projeto Deposito-Fechado                               ||
||30/01/08||Valdir      ||Projeto Deposito-Fechado                               ||
||13/06/08||Katia       ||Protheus 10 - cusuario para cusername                  ||
||30/07/08||Luiz Cesar  ||Projeto de Rezende.                                    ||
||03/09/08||Henrique/   ||Ajuste com problemas de endereçamento                  ||
||        ||Katia       ||Retirando a gravacao do d3_localiz, para gerar SDA     ||
||09/03/09||Marion      ||Tratamento para latas 16oz.                            ||
||27/04/09||Luiz Cesar  ||Inserir UF da Placa                                    ||
||14/10/09||Luis Alberto||Alteracao do conteudo do campo F2_A_DEPF em funcao     ||
||        ||            ||da implantacao do projeto on site Ambev Jaguariuna     ||
||        ||            ||S= Remessa p/on site com origem no deposito da Crown   ||
||        ||            ||E= Remessa p/on site com origem em armazem externo     ||
||04/01/10||Luis Alberto||Quando for faturamento de tampas(CEMA-Manaus ou Distr) ||
||        ||            ||utilizar o campo B5_QPA  para calcular o volume.       ||
||13/04/10||Luiz Cesar  ||Importacao de latas considerar codigo 43               ||
||18/10/10||Ricardo Lima||Problema de enderecamento no deposito fechado          ||
||20/10/10||Ricardo Lima||alteracao do local da tabela sb6 para o projeto PIA    ||
||17/01/11||J.Francisco ||Verificacao dos Codigos pelo Grupo                     ||
||        ||            ||Chamado : 208014 Projeto A024/10                       ||
||31/05/11||Luis Alberto||Chamada da funcao EST18I() para geracao de movimento   ||
||        ||            ||na tabela PBW-Movimento material embalagem             ||
||        ||            ||Chamado : 213421 Projeto Controle Mat.Embalagem        ||
||14/06/11||Luis Alberto||Inclusao do parametro CE_FLAGME para controlar se a    ||
||        ||            ||filial vai utilizar o novo procedimento de controle de ||
||        ||            ||material de embalagem.Essa solicitacao foi fetia para  ||
||        ||            ||que o projeto seja implantado primeiro em Cabreuva e   ||
||        ||            ||depois em Ponta Grossa e Aruma.                        ||
||        ||            ||Chamado : 213421 Projeto Controle Mat.Embalagem        ||
³ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´³
³³30/09/11³³Felipe MRC  ³³Cria registro no SB2 no almoxarifado destino caso o    ³³
³³        ³³            ³³mesmo nao existe. Faz isso antes de gerar movimentacao ³³
³³        ³³            ³³de entrada no almoxarifado (SD3). Chamado 227145       ³³
³ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´³
³³02/10/14³³Alberto     ³³Projeto SIAGFE- Alterar o municipio de redespacho      ³³
³³        ³³            ³³no documento de carga doo modulo SIGAFE,               ³³
³³        ³³            ³³gravando o municipio de redespacho cadastrado no       ³³
³³        ³³            ³³cliente.                          Chamado 279402       ³³
³ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´³
³³23/02/18³³Alex Borges ³³Projeto Protheus 12. Mudança no indice da SA1.         ³³
³³        ³³            ³³Chamado 362811.                                        ³³
³ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´³
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alteraçao 08/08 - Daniel Pelegrinelli (Microsiga) - Transferencia de estoque de terceiros³
//³e acerto de movimentacao de custo.                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
User Function M460FIM()

/*--------------------------------------------------------------------------------------------------------------*
* Incluido em 01/10/07 por Luiz Cesar Silva -  Gravacao da Placa, Calculo do Volume, peso bruto e peso liquido
*---------------------------------------------------------------------------------------------------------------*/
Local _cPlc  := ""

// Luiz Cesar - 27/04/2009 - Gravar UF da placa
Local _cPlUF := ""

Local _npbruto := 0
Local _npliqui := 0
Local _nvolume1:= 0
Local _nqe     := 0

*-------------------------------------------*
* Incluido por Marion em 25/06/07 - Projeto CEMA *
*-------------------------------------------*
Private _cCliDep := GetMv("CE_CLIDEP")
*-------------------------------------------*

*--------------------------------------------*
*Incluido por Marion em 09/03/09 - Latas 16oz*
*--------------------------------------------*
Private _c16ozIni := GETMV('CE_16OZINI')
Private _c16ozFim := GETMV('CE_16OZFIM')
*---------------------------------------*
Private _cFlagME  := GetMv("CE_FLAGME") //Alberto 14/06/11 - Projeto controle mat.embalagem(parametro que identifica se a rotina sera utilizada na filial)
//Controle de integracao com o GFE. Alberto 02/10/14- Projeto GFE
Private _lIntGFE := GetMv("MV_INTGFE")

_xAlias  := GetArea()

_cNunNf  := SF2->F2_DOC
_cSerNf  := SF2->F2_SERIE
_cClien  := SF2->F2_CLIENTE
_cLoja   := SF2->F2_LOJA
_cIdenB6 := ""
_cTesD2  := ""
_cPoder  := ""
*-------------------------------------------*
* Eliminado por Alexandre-InntecNet em 30/01/2008 - Projeto Deposito Fechado*
*-------------------------------------------*
//_cCliDep := ""
*-------------------------------------------*
_cAlmox  := ""
_cUsuar  := cUsername
_cCustB2 := 0
_cCusD3  := 0
_cF2tip  := SF2->F2_TIPO
_cd3Tip  := ""
_cB1loc  := ""
xCOD_PRO := {}
_cLocaliz:= space(15)
*
//Utilização de Parametros
//Utilização de Parametros
_xAlmor := GETMV("MV_X_ALPRO") //(Armazém Padrão)
_xAlmfo := GETMV("MV_X_AL3FO") // (Armazém Terceiro Fornecedor)-51
_xAlmcl := GETMV("MV_X_AL3CL") // (Armazém Terceiro Cliente) -52
_xTmdev := GETMV("MV_X_TMDE") //(Tipo de Movimentação Devolução 3)
_xTmrev := GETMV("MV_X_TMRE") //(Tipo de Movimentação Remessa 3)
_xTmren := GETMV("MV_X_TMRV") //(Tipo de Movimentação Remessa Valorizada)
_xEndter:= GETMV("MV_X_END3") //(Endereço de terceiros -0052)
_xTmden := GETMV("MV_X_TMNV")  //(Tipo de Movimentação de Sucata - Nao valorizado) -009.

/*--------------------------------------------------------------------------------------------------------------*
* Incluido em 01/10/07 por Luiz Cesar Silva -  Gravacao da Placa, Calculo do Volume, peso bruto e peso liquido
*---------------------------------------------------------------------------------------------------------------*/

SD2->(DbSetOrder(3))
IF SD2->(DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE))   
   While !SD2->(eof()) .and. SD2->D2_DOC=SF2->F2_DOC .AND. SD2->D2_SERIE = SF2->F2_SERIE
      
		  SB1->(DbSetOrder(1))
		  SB1->(DbSeek(xFilial("SB1")+SD2->D2_COD))	  
		  	  
		  SC5->(dbsetorder(1))	  
		  IF SC5->(Dbseek(xFilial("SC5")+SD2->D2_PEDIDO)) .and. Alltrim(SC5->C5_A_PLACA)<>''
		     _cPlc := SC5->C5_A_PLACA

             // Luiz Cesar - 27/04/2009 - Gravar UF da placa
             _cPlUF := SC5->C5_A_UFP

		  endif
		  
          If !SF2->F2_TIPO $ "I|C|P"
             if SF2->F2_PBRUTO=0
                _npbruto := _npbruto + (SD2->D2_QUANT*SB1->B1_PESOBR)
             Endif            
             _npliqui := _npliqui + (SD2->D2_QUANT*SB1->B1_PESO)
             
             IF SM0->M0_CODIGO+SM0->M0_CODFIL $ "0101|0901" // CEMA AMAZONIA ou DISTRIBUIDORA
     	        SB1->(dbSetOrder(1))
     		    SB1->(DbSeek(xFilial("SB1") + SD2->D2_COD))
//              _nqe := SB1->B1_QE
     	        SB5->(dbSetOrder(1))
     		    SB5->(DbSeek(xFilial("SB5") + SD2->D2_COD))
                _nqe := SB5->B5_QPA // Alberto - 04/01/10 - Utilizar qtde padrao apontamento
             else              
     	        SB5->(dbSetOrder(1))
     		    SB5->(DbSeek(xFilial("SB5") + SD2->D2_COD))
                _nqe := SB5->B5_QPA
		     endif
		     *------------------------------------------*
             *Alterado por J.Francisco em 17/01/11 - A024/10 *
             *------------------------------------------*
             if SF2->F2_VOLUME1=0 .and. _nqe<>0             		
                if Posicione("SBM",1,xFilial("SBM") + SD2->D2_GRUPO, "BM_A_TIPO") $ "T|L"
    		       _nvolume1	:= _nvolume1   + (SD2->D2_QUANT / _nqe)
                endif
             Endif
             *------------------------------------------*

          Endif
          SD2->(dbskip())
      end 
Endif
if _npbruto > 0  .or. _nPliqui > 0 .or. _nvolume1 > 0 .or. _cPlc<>''
   if RecLock("SF2",.F.)     
         if _npbruto > 0
            SF2->F2_PBRUTO := _npbruto
         endif   
         if _nPliqui > 0
            SF2->F2_PLIQUI := _nPliqui
         endif
         IF _nVolume1 > 0
            _nvolume1:= if( _nVolume1 > int(_nVOLUME1), int(_nVOLUME1)+1 , int(_nVOLUME1))   
            SF2->F2_VOLUME1 := _nvolume1
         endif
                             
         if _cPlc<>'' .and. Alltrim(SF2->F2_A_PLACA)='' 
            SF2->F2_A_PLACA := _cPlc

            // Luiz Cesar - 27/04/2009 - Gravar UF da placa
            SF2->F2_A_UFP   := _cPlUF

         endif
         Msunlock()
   endif  
endif

/*-----------------------------------------------------------------------------------------------------------------------------------*
* Alterado em 01/10/07 por Luiz Cesar Silva -  Fim da sequencia para Gravacao da Placa, Calculo do Volume, peso bruto e peso liquido
*------------------------------------------------------------------------------------------------------------------------------------*/

// LUIZ CESAR - 30/07/08 HABILITADO PONTO DE ENTRADA PARA OUTRAS FILIAIS - PROJETO RESENDE
/*
// Programa apenas para Cabreuva
*-------------------------------------------*
* Alterado em 17/07/07 por Marion - Projeto CEMA *
*-------------------------------------------*
//IF SM0->M0_CODFIL <> "01" 
IF SM0->M0_CODIGO+SM0->M0_CODFIL <> "0102"
*-------------------------------------------*
	//ALERT("Apenas para a filial 01 - Cabreuva")
	return
Endif
*/  

IF SB1->B1_RASTRO $ "L/S"
	ALERT("Produto com rastro, não sera feita rotina de transferencia para armazem de terceiros")
	return
Endif

DbSelectArea("SD2")       // Seleciona Registros dos Itens da Nota
DbSetOrder(3)
IF DbSeek(xFilial()+_cNunNf+_cSerNf)
	_xAlia8  := GetArea()
	While !eof() .and. D2_DOC == _cNunNf .AND. D2_SERIE == _cSerNf
		AADD(xCOD_PRO	,SD2->D2_COD)
		DbSelectArea("SD2")
		DBSKIP()
	END
	RestArea(_xAlia8)
	For I:=1 to Len(xCOD_PRO)
		_cNfOri  := SD2->D2_NFORI
		_cSerOri := SD2->D2_SERIORI
		_cCodPro := SD2->D2_COD
		_cPreD2  := SD2->D2_PRCVEN
		_cPreUn  := SD2->D2_PRUNIT
		_cTesD2  := SD2->D2_TES
		_cCfD2   := SD2->D2_CF
		_cQtdD2  := SD2->D2_QUANT
		_cUnMed  := SD2->D2_UM
		_cTipD2  := SD2->D2_TP
		_cPedD2  := SD2->D2_PEDIDO
		_cLocD2  := SD2->D2_LOCAL
		_cIteC6  := SD2->D2_ITEMPV
		_cEstD2  := SD2->D2_EST
		_cTipoD2 := SD2->D2_TIPO
		_cItemD2 := SD2->D2_ITEM
		_cPerIpi :=	SD2->D2_IPI
		_cNumSeq := SD2->D2_NUMSEQ
		_cGrupD2 := SD2->D2_GRUPO
		_cClaFis := SD2->D2_CLASFIS
		_cContD2 := SD2->D2_CONTA
		_cCustd2 := SD2->D2_CUSTO1
		_cIdenB6 := SD2->D2_IDENTB6
		_cOrig   := xFilial()+_cNunNf+_cSerNf+_cItemD2 // CAMPO TAMANHO DE 15
		_cC6Lliz := SC6->C6_LOCALIZ
		
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial()+_cCodPro)
		_cB1loc := SB1->B1_LOCALIZ
	
		DbSelectArea("SF4")
		DbSetOrder(1)
		IF DbSeek(xFilial()+_cTesD2)
			_cPoder  := F4_PODER3
			_cSiRet  := F4_NFRET  // Campo customizado para Nota Fiscal de Retorno (Simula NFret)
			_cTesRet := "189"     // Retorno de Deposito de Armazem
    

            *------------------------------------------------*
            * Alberto - 31/05/11 - Projeto Controle Mat.Embalagem  *
            *------------------------------------------------*           
			//1=Nao se aplica;2=Entrada Crown;3=Entrada Crown Saida Cliente;4=Saida Crown Entrada Cliente;5=Saida Crown
			If _cFlagME = "S" .AND. !SF4->F4_A_MOVEM $ " /1"  //Alberto - 14/06/11 - Projeto controle Mat.Embalagem
			    //Verifica se o codigo do produto consta na tabela PBZ- Kit Material Embalagem
				PBZ->(DbGOTOP())    
				_lMatEmb =.f.
				While !PBZ->(Eof())  .and. !_lMatEmb
				   If PBZ->(PBZ_A_PAL) = SD2->D2_COD
					  _lMatEmb =.t.
				   Endif
				   If PBZ->(PBZ_A_FOL) = SD2->D2_COD
					  _lMatEmb =.t.
				   Endif
				   If PBZ->(PBZ_A_QUA) = SD2->D2_COD
					  _lMatEmb =.t.
				   Endif
			   	   PBZ->(DbSkip())
			    End
			    If _lMatEmb  //Se encontrou o codigo como material de embalagem
	        	    _cCodCli:= SUBSTR(GetMv("CE_CODEMP"),1,6)
    	        	_cLojCli:= SUBSTR(GetMv("CE_CODEMP"),7,2)
	        	    If !Posicione("SBM",1,xFilial("SBM") + SD2->D2_GRUPO, "BM_A_TIPO") $ "T|L"
		        	    If SF4->F4_A_MOVEM == '2'   
    		        		U_EST18I("PBW",0,3,"SD2","E",SD2->D2_COD,SD2->D2_SERIE,SD2->D2_DOC,_cCodCli,_cLojCli,SD2->D2_QUANT,"1","NF "+SD2->D2_DOC)
	        		    Elseif SF4->F4_A_MOVEM == '3'
    	        			U_EST18I("PBW",0,3,"SD2","E",SD2->D2_COD,SD2->D2_SERIE,SD2->D2_DOC,_cCodCli,_cLojCli,SD2->D2_QUANT,"1","NF "+SD2->D2_DOC)
        	    			U_EST18I("PBW",0,3,"SD2","S",SD2->D2_COD,SD2->D2_SERIE,SD2->D2_DOC,SD2->D2_CLIENTE,SD2->D2_LOJA,SD2->D2_QUANT,"2","NF "+SD2->D2_DOC)
		        	    Elseif SF4->F4_A_MOVEM == '4'
    		        		U_EST18I("PBW",0,3,"SD2","S",SD2->D2_COD,SD2->D2_SERIE,SD2->D2_DOC,_cCodCli,_cLojCli,SD2->D2_QUANT,"2","NF "+SD2->D2_DOC)
        		    		U_EST18I("PBW",0,3,"SD2","E",SD2->D2_COD,SD2->D2_SERIE,SD2->D2_DOC,SD2->D2_CLIENTE,SD2->D2_LOJA,SD2->D2_QUANT,"2","NF "+SD2->D2_DOC)
	        	    	Elseif SF4->F4_A_MOVEM == '5'
    	        			U_EST18I("PBW",0,3,"SD2","S",SD2->D2_COD,SD2->D2_SERIE,SD2->D2_DOC,_cCodCli,_cLojCli,SD2->D2_QUANT,"1","NF "+SD2->D2_DOC)
	    	        	Endif             
	            	Endif
    	        Endif
            Endif
            *-------------------------------------------------------------*
            * Alberto - 31/05/11 - Fim alteracao Projeto Controle Mat.Embalagem  *
            *-------------------------------------------------------------*                        
             
			/*---------------------------------------------------------------*
			 *  Alterado por Felipe - 13/04/2006                             *
			 *---------------------------------------------------------------*/
			//IF _cPoder == "R"
			/*---------------------------------------------------------------*/
	
			IF _cPoder == "R" .AND. _cSiRet <> ' '
				DbSelectArea("SC5")
				DbSetOrder(1)
				IF DbSeek(xFilial()+_cPedD2)
					IF !EMPTY(C5_DEPOSIT)
						_cAlmox := C5_DEPOSIT
						_xEndter:= "0008"
                        *------------------------------------------------*
                        * Alterado por Marion em 25/06/07 - Projeto CEMA *
                        *------------------------------------------------*                        
						IF C5_CLIENTE $ _cCliDep
                        *-------------------------------------------*                        						
							dbSelectArea("SA1")
							//dbSetOrder(9) 23/02/18 - Alex Borges - Chamado 362811
							dbOrderNickName("SA1DEPF")  
							If dbSeek(xFilial()+_cAlmox)
								_cCliRem := A1_COD
								_cLjaRem := A1_LOJA    
                               *--------------------------------------------------------------*
                               * INCLUIDO POR VALDIR INNTECNET PARA ENVIAR TRANSITO PARA DEP.FECHADO *
                               *--------------------------------------------------------------*                								
	                           *--------------------------------------------------------------*
       		                   * Incluido por Alberto em 14/10/09 - Projeto On Site Ambev Jaguariuna *
       		                   * Diferenciar a origem da remessa para on site                         *
              		           *--------------------------------------------------------------*
								//Tes que define se trata de uma operacao de remessa para on site originaria de um armazem externo
							   _cTESONSI := GetMv("CE_TESONSI")  
                               DbselectArea("SF2")
                               If Reclock("SF2",.f.)
                                  If _cTesD2 $ _cTESONSI
									  SF2->F2_A_DEPF:="T" //Remessa para on site com origem armazem externo
                                  Else
									  SF2->F2_A_DEPF:="S" //Remessa para on site com origem no deposito da Crown
                                  Endif
								  MsUnlock()
							   Endif
              		           *--------------------------------------------------------------*
							ELSE
                               *-------------------------------------------*
                               * Alterado por Marion em 25/06/07 - Projeto CEMA *
                               *-------------------------------------------*                        
								Alert("Cliente: " + _cCliDep + " nao tem deposito","Aviso",.t.,3000)            
								*-------------------------------------------*                        
							Endif
						ELSE
							_cCliRem := C5_CLIENTE
							_cLjaRem := C5_LOJACLI
						ENDIF
					ELSEIF _cF2tip $ "B/D" //O Deposito tem que estar vazio - Inicio Daniel
						_cAlmox := _xAlmfo
				    ELSE
					
					/*---------------------------------------------------------------*
					 *  Alterado por Felipe - 19/04/2006                             *
					 *---------------------------------------------------------------*/
										
				   		MsgStop("Campo deposito no pedido de venda nao preenchido","Aviso",.t.,3000)
				   		
					/*---------------------------------------------------------------*/
				   		
					ENDIF
				ENDIF

				DbSelectArea("SB2")
				DbSetOrder(1)
				IF DbSeek(xFilial()+_cCodPro+_cAlmox)
					Reclock("SB2",.F.)
					SB2->B2_QACLASS := 0
					MsUnlock()
				ENDIF
				
				DbSelectArea("SB2")
				DbSetOrder(1)
				IF DbSeek(xFilial()+_cCodPro+_xAlmor)
					_cCustB2 := B2_CM1              //Busca Custo Medio
				ELSE
					DbSelectArea("SB2")
					DbSetOrder(1)
					dbgotop()
					IF ! DbSeek(xFilial()+_cCodPro+_cAlmox)
						_cCustB2 := _cCustd2
						DbSelectArea("SB2")
						Reclock("SB2",.T.)              //Cria registro no SB2 caso nao exista
						SB2->B2_FILIAL  := xFilial()
						SB2->B2_COD     := _cCodPro
						SB2->B2_LOCAL   := _cAlmox
						SB2->B2_CM1     := _cCustB2
						SB2->B2_QATU    := 0
						SB2->B2_VATU1   := 0
						MsUnlock()
					ENDIF
				ENDIF
				
                // Luiz Cesar - 30/07/2008 - Projeto Resende
                *-----------------------------------------------------------------*
                * Incluido por Alberto em 14/10/09 - Projeto On Site Ambev Jaguariuna     *
                * Diferenciar a origem da remessa para on site atraves do campo F2_A_DEPF *
                * S=Remessa para on site com origem do deposito da Crown                  *
                * E=Remessa para on site com origem em armazem externo(ja recebida)       *
                * T=Remessa para on site com origem em armazem externo(em transito)       *
                *-----------------------------------------------------------------*
//				IF SF2->F2_A_DEPF<>"S" .AND. ALLTRIM(SF2->F2_A_PRDEP)= ""
				IF  EMPTY(SF2->F2_A_DEPF) .AND. ALLTRIM(SF2->F2_A_PRDEP)= ""
                *--------------------------------------------------------------*
				   DBSelectArea("SB6")  //Alterar local do B6
				   DBSetOrder(1)
				   IF DbSeek(xFilial()+_cCodPro+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_IDENTB6)
				      Reclock("SB6",.F.)
					  SB6->B6_LOCAL := _cAlmox
					  MsUnlock()
				   ENDIF
				ENDIF
				   
				/*-------------------------------------------------------------------------------* 
				 *Alteracao para o projeto PIA - local do b6 para 01 - Ricardo Lima - 20/10/2010 *
				 *-------------------------------------------------------------------------------*/
								
				   DBSelectArea("SA1")
				   DBSetOrder(1)
				   DbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA)
				      IF !EMPTY(SA1->A1_A_OPER)
				         DBSelectArea("SB6")
				         DBSetOrder(1)
				            IF DbSeek(xFilial("SB6")+_cCodPro+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_IDENTB6)
				               Reclock("SB6",.F.)
					           SB6->B6_LOCAL := "01"
					           MsUnlock()
				            ENDIF
				      ENDIF
				/*-------------------------------------------------------------------*/
				
				
				
				_cCusD3 := _cCustB2 * _cQtdD2                         
				
				
				IF _cCusD3 == 0
					ALERT("O produto: "+_cCodPro+",no armazem "+_cAlmox+",esta sem custo medio")
				Endif

               /*-------------------------------------------------------------------------------------------------------------------*
               * Alterado por Katia Bugov e Henrique (Microsiga), para nao gravar o campo d3_localiz, pois se gravar nao grava o SDA*
               *-------------------------------------------------------------------------------------------------------------------*/

				// Felipe - 30/09/11 - Cria registro no SB2 no almoxarifado destino caso nao exista
				dbSelectArea("SB2")
				dbSetOrder(1)
				If !dbSeek( xFilial("SB2") + _cCodPro + _cAlmox )
					Reclock("SB2",.T.)
					SB2->B2_FILIAL  := xFilial("SB2")
					SB2->B2_COD     := _cCodPro
					SB2->B2_LOCAL   := _cAlmox
					SB2->B2_CM1     := _cCustB2
					SB2->B2_QATU    := 0
					SB2->B2_VATU1   := 0
					SB2->(MsUnlock())
				EndIf
			
				aVetor := {}
				lMsErroAuto := .F.
				aVetor:={ {"D3_CF" , "DE6", NIL},;
				{"D3_FILIAL"  , xFilial() , NIL},;
				{"D3_UM"      , _cUnMed   , NIL},;
				{"D3_OP"      , ""        , NIL},; 
                {"D3_LOCAL"   , _cAlmox   , NIL},;
				{"D3_COD"     , _cCodPro  , NIL},;
				{"D3_QUANT"   , _cQtdD2   , NIL},;
				{"D3_EMISSAO" , ddatabase , NIL},;
				{"D3_CUSTO1"  , 0   	  , NIL},;//{"D3_CUSTO1"  , _cCusD3   , NIL},;
				{"D3_TIPO"    , _cTipD2   , NIL},;
				{"D3_DOC"     , _cNunNf   , NIL},;
				{"D3_ORIGEM"  , _cOrig    , NIL},;
				{"D3_USUARIO" , _cUsuar   , NIL},;
				{"D3_TM"      , _xTmden   , NIL},;//{"D3_TM"      , _xTmdev   , NIL},;
				{"D3_IDENT"   , _cIdenB6  , NIL},;
				{"D3_CHAVE"   , "E0"      , NIL},;
				{"D3_CONTA"   , _cContD2  , NIL},;// Luis Alberto - 16/05/07
				{"AUTEXPLODE" , "S"       , NIL}}
				
				SD3->(DbSetOrder(2))
				SD3->(DbSeek(xFilial("SD3")+_cNunNf))
				MSExecAuto({|x,y| Mata240(x,y)},aVetor,3)
				If lMsErroAuto
					cFileLog := ""
					cPath := ""
					
					AutoGrLog("INICIANDO O LOG")
					AutoGrLog("---------------")
					AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
					AutoGrLog("DATA...............: "+Dtoc(MsDate()))
					AutoGrLog("HORA...............: "+Time())
					AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
					AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
					AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
					AutoGrLog("VERSÃO.............: "+GetVersao())
					AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
					AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
					AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
					AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
					AutoGrLog("USUÁRIO............: "+cUsername)
					
					cFileLog := NomeAutoLog()
					
					If cFileLog <> ""
						MostraErro(cPath,cFileLog)
					Endif
				EndIf
               *-------------------------------------------------------------------------------------------------------------------*/				

				/*---------------------------------------------------------------*
				*  Alterado por Alberto - 03/04/2007                             *
				*---------------------------------------------------------------*/
				IF _cB1loc =="S" 

					DBSELECTAREA("SDA")
					DBSETORDER(1)
					IF DBSEEK(XFILIAL("SDA")+SD3->D3_COD+SD3->D3_LOCAL+SD3->D3_NUMSEQ+SD3->D3_DOC)
					/*---------------------------------------------------------------*
				     Ricardo Lima 18/10/2010 - Enderecamento Deposito Fechado
					 *---------------------------------------------------------------*/
						  	DBSELECTAREA("SBE")  
	                        DBSETORDER(1)
                            DBSEEK(XFILIAL("SBE")+SDA->DA_LOCAL+_xEndter)

						Begin Sequence
							cItem := '0001'
							aCAB  :={{"DA_PRODUTO",SDA->DA_PRODUTO				, nil},;
					 		         {"DA_LOCAL"  ,SDA->DA_LOCAL 				, nil},;
									 {"DA_NUMSEQ" ,SDA->DA_NUMSEQ				, nil},;
									 {"DA_DOC"    ,SDA->DA_DOC					, nil}}
									  
							aITENS:={{{"DB_ITEM"   ,cItem   					, nil},;
									  {"DB_LOCALIZ",SBE->BE_LOCALIZ            	, nil},;
				                      {"DB_QUANT"  ,_cQtdD2             		, nil},;
						 			  {"DB_DATA"   ,dDataBase     				, nil}}}
     				*----------------------------------------------------------------*
							 
							nModuloOld  := nModulo
							nModulo     := 4
							lMSHelpAuto := .T.
							lMSErroAuto := .F.
							SX3->(DbSetOrder(1))
							msExecAuto({|x,y,z|mata265(x,y,z)},aCab,aItens,3)
							nModulo := nModuloOld
							lMSHelpAuto := .F.
							If lMsErroAuto
								cFileLog := ""
								cPath := ""
						
								AutoGrLog("INICIANDO O LOG")
								AutoGrLog("---------------")
								AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
								AutoGrLog("DATA...............: "+Dtoc(MsDate()))
								AutoGrLog("HORA...............: "+Time())
								AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
								AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
								AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
								AutoGrLog("VERSÃO.............: "+GetVersao())
								AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
								AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
								AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
								AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
								AutoGrLog("USUÁRIO............: "+cUsername)
						
								cFileLog := NomeAutoLog()
						
								If cFileLog <> ""
									MostraErro(cPath,cFileLog)
								Endif
								Break
							EndIf
				
						End Sequence

					ENDIF
				ENDIF
				// Inicio Transferencia para armazem origem no SD3
			ENDIF
		ENDIF
		DBSelectArea("SD2")
		DBSKIP()
	NEXT
ENDIF

//Alberto - 02/10/14- Chamado 279402-Projego GFE
//Gravar o municipio de redespacho no documento de carga
If !EMPTY(SF2->F2_REDESP) //Esse campo identifca que houve redespacho
   if _lIntGFE
	   //Localiza codigo emitente da transportadora do primeiro trecho do redespacho
	   DBselectarea("GU3")
	   Dbsetorder(13) 
	   IF Dbseek(xfilial("GU3")+SF2->F2_TRANSP)
		   _cEmitente :=GU3_CDEMIT    

		   DBselectarea("GWU")
		   Dbsetorder(4)
		   Dbseek(xfilial("GWU")+SF2->F2_DOC)
		   While !eof() .and. GWU_NRDC = SF2->F2_DOC
	    	  If GWU_SERDC = SF2->F2_SERIE .AND. GWU_CDTRP = _cEmitente
    	    	 if RecLock("GWU",.F.)     
	    	    	GWU->GWU_NRCIDD := SA1->A1_A_MURED
				    Msunlock()
	    	     Endif
		      Endif
    		  DBSKIP()
		   Enddo
	   Endif
   Endif
Endif


RestArea(_xAlias)
// Retorna a data base
U_fAltdBase(.f.)

//vtalert("final")

Return