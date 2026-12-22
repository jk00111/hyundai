package iit.hdLims.cm.service;

import iit.hdLims.cm.vo.Cm07VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm07Service {

	public List<Cm07VO> selectBrandList(EgovMap map);
}
