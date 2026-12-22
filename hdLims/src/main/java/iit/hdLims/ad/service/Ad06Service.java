package iit.hdLims.ad.service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.ad.vo.Ad06VO;
import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

public interface Ad06Service {
    List<ArReqVO> selectRequestListByItemCd(EgovMap map);

    List<EgovMap> findOwnTypeListByUser(EgovMap map);

    List<Ad06VO> selectListSmpInfoByReqNoList(EgovMap map);

    List<Ad06VO> selectListSmpInfoByReqNoListWhenChangeDt(EgovMap map);
}
