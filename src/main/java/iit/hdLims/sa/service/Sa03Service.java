package iit.hdLims.sa.service;

import iit.hdLims.sa.vo.Sa01VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sa03Service {

	public List<Sa01VO> highRiskCount(EgovMap egovMap) throws Exception;
}
