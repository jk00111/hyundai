package iit.hdLims.rs.service;

import iit.hdLims.rs.vo.Rs05VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Rs06Service {

	List<Rs05VO> selectRsMdumDiarCnfmList(EgovMap map) throws Exception;

	int updateRs0601McnfmLst(EgovMap map) throws Exception;

}
