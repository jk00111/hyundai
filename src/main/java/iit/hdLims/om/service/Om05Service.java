package iit.hdLims.om.service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.om.vo.Om05VO;

import java.util.List;

public interface Om05Service {

    List<Om05VO> selectOmOrdrDetailLst(EgovMap map) throws Exception;

    List<Om05VO> selectOmOrdrReqDetailLst(EgovMap map) throws Exception;

    int updateOmOrdrReqCnfm(EgovMap map) throws Exception;

    int updateOmOrdrOmsLink(EgovMap map) throws Exception;

    /*
    public int rejectOmOrdrReqCnfm(EgovMap map) throws Exception;   //구매요청 반려
    */
}
