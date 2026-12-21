package iit.hdLims.om.service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.om.vo.Om01VO;
import iit.hdLims.om.vo.Om10VO;

import java.util.List;

public interface Om01Service {

    List<Om01VO> selectOm0101MList(EgovMap map) throws Exception;

    List<Om10VO> selectOm0102DList(EgovMap map) throws Exception;

    EgovMap selectOm0101D(EgovMap map) throws Exception;

    int saveOm0101D(EgovMap map) throws Exception;

    int updateOm0102Dlst(EgovMap map) throws Exception;

}
