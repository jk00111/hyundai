package iit.hdwp.io.service.impl;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.cm.dao.Cm06DAO;
import iit.hdwp.cm.dao.Cm07DAO;
import iit.hdwp.io.dao.Io01DAO;
import iit.hdwp.io.service.Io01Service;
import iit.hdwp.io.vo.TkawyVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class Io01ServiceImpl extends EgovAbstractServiceImpl implements Io01Service {
    @Autowired
    private Io01DAO dao;

    @Autowired
    private Cm07DAO cm07DAO;

    @Autowired
    private Cm06DAO cm06DAO;

    @Override
    public TkawyVO saveTkawy(EgovMap egovMap) throws Exception {
        //alert Id 저장
        egovMap.put("alertId", cm07DAO.alertInfoSave(egovMap));
        //SMS 전송 저장
        egovMap.put("smsId", cm06DAO.smsInfoSave(egovMap));
        return dao.saveTkawy(egovMap);
    }

    @Override
    public int deleteTkawy(EgovMap egovMap) throws Exception {
        //알림
        cm07DAO.alertInfoAllDelete(egovMap);
        //SMS
        cm06DAO.smsInfoAllDelete(egovMap);
        return dao.deleteTkawy(egovMap);
    }

    @Override
    public TkawyVO selectkawy(EgovMap egovMap) {
        return dao.selectkawy(egovMap);
    }

    @Override
    public List<TkawyVO> selectListkawy(EgovMap egovMap) {
        return dao.selectListkawy(egovMap);
    }

    @Override
    public List<TkawyVO> tkawyCount(EgovMap egovMap) {
        return dao.tkawyCount(egovMap);
    }

}
