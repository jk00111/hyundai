package iit.hdLims.ad.service.impl;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.ad.dao.Ad06DAO;
import iit.hdLims.ad.service.Ad06Service;
import iit.hdLims.ad.vo.Ad06VO;
import iit.hdLims.ar.vo.ArReqVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class Ad06ServiceImpl extends EgovAbstractServiceImpl implements Ad06Service {
    @Autowired
    private Ad06DAO dao;

    @Override
    public List<ArReqVO> selectRequestListByItemCd(EgovMap map) {
        return dao.selectRequestListByItemCd(map);
    }

    @Override
    public List<EgovMap> findOwnTypeListByUser(EgovMap map) {
        return dao.selectListOwnTypeByUser(map);
    }

    @Override
    public List<Ad06VO> selectListSmpInfoByReqNoList(EgovMap map) {
        return dao.selectListSmpInfoByReqNoList(map);
    }

    @Override
    public List<Ad06VO> selectListSmpInfoByReqNoListWhenChangeDt(EgovMap map) {
        return dao.selectListSmpInfoByReqNoListWhenChangeDt(map);
    }
}
