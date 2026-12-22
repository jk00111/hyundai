package iit.hdwp.in.service;

import iit.hdwp.in.vo.In05VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface In05Service {

	public List<In05VO> selectImpisList(EgovMap map);

	public int impisSave(EgovMap map) throws Exception;

	public int impisSaveTemp(EgovMap map);

	public In05VO selectImpis(EgovMap egovMap) throws Exception;

	public int impisDelete(EgovMap map) throws Exception;
}
