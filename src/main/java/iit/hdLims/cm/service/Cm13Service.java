package iit.hdLims.cm.service;

import iit.hdLims.cm.vo.AnalysisVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm13Service {

	public List<AnalysisVO> selectListAnalysis(EgovMap egovMap) throws Exception;

}
