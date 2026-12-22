package iit.hdLims.cm.service;

import iit.hdLims.cm.vo.TkawyVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm10Service {

	public List<TkawyVO> selectListkawy(EgovMap egovMap) throws Exception;
}
