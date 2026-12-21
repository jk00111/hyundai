package iit.hdLims.rs.dao;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.rs.vo.Rs05SubVO;
import iit.hdLims.rs.vo.Rs05VO;
import iit.hdLims.util.CommonUtil;
import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class Rs03DAO extends EgovAbstractMapper {
    private static final Logger log = LogManager.getLogger();

    public List<Rs05VO> selectRsStrinDiarCnfmList(EgovMap map) throws Exception {
        return selectList("rs03.selectRsStrinDiarCnfmList", map);
    }

    public int updateRs0301McnfmLst(EgovMap map) throws Exception {
        return update("rs03.updateRs0301McnfmLst", map);
    }

    public Integer updateSkill(Rs05SubVO vo) {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        return update("rs03.updateSkill", map);
    }

    public Integer updateSkill2(Rs05SubVO vo) {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        return update("rs03.updateSkill2", map);
    }

    public Integer updateSubst(Rs05SubVO vo) {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        return update("rs03.updateSubst", map);
    }

    public Integer updateSubst2(Rs05SubVO vo) {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        return update("rs03.updateSubst2", map);
    }

    public Integer updateStatusToChecked() {
        return update("rs03.updateStatusToChecked");
    }
}
