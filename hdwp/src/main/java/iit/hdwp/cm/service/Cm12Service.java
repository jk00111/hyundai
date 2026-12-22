package iit.hdwp.cm.service;

import iit.hdwp.cm.vo.Cm12VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Cm12Service {

	public List<Cm12VO> selectBrandList(EgovMap map) throws Exception;

	public List<Cm12VO> selectBizplcList(EgovMap map) throws Exception;

	public List<Cm12VO> selectFgnList(EgovMap map) throws Exception;

}
