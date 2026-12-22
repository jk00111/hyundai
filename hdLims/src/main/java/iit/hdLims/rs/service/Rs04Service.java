package iit.hdLims.rs.service;

import iit.hdLims.rs.vo.Rs01VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Rs04Service {

	public List<Rs01VO> selectRs0401MleftLst(EgovMap map) throws Exception;

	public List<EgovMap> selectRs0401MRightLst(EgovMap map) throws Exception;

}
