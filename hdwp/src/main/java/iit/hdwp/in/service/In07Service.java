package iit.hdwp.in.service;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.in.vo.In07VO;

public interface In07Service {

	public List<In07VO> selectImpisList(EgovMap map);

	public int impisSave(EgovMap map) throws Exception;

	public int impisSaveTemp(EgovMap map);

	public In07VO selectImpis(EgovMap egovMap) throws Exception;

	public int impisDelete(EgovMap map) throws Exception;
}
