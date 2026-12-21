package iit.hdLims.sa.service;

import iit.hdLims.sa.vo.Sa01VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Sa01Service {

	public List<Sa01VO> complainCount(EgovMap egovMap) throws Exception;
}
