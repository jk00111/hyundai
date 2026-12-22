package iit.hdLims.sa.service;

import iit.hdLims.sa.vo.Sa01VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sa06Service {

	public List<Sa01VO> jumHotissueCount(EgovMap egovMap) throws Exception;

	public List<Sa01VO> jumHotissueCount2(EgovMap egovMap) throws Exception;

	public List<Sa01VO> jumHotissueCount3(EgovMap egovMap) throws Exception;
}
