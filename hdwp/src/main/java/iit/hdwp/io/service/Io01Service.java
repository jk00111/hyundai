package iit.hdwp.io.service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.io.vo.TkawyVO;

import java.util.List;


public interface Io01Service {
    public TkawyVO saveTkawy(EgovMap egovMap) throws Exception;

    public int deleteTkawy(EgovMap egovMap) throws Exception;

    public TkawyVO selectkawy(EgovMap egovMap) throws Exception;

    public List<TkawyVO> selectListkawy(EgovMap egovMap) throws Exception;

    public List<TkawyVO> tkawyCount(EgovMap egovMap) throws Exception;
}
