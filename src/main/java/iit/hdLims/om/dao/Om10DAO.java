package iit.hdLims.om.dao;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.cm.vo.CodeVO;
import iit.hdLims.om.vo.Om10VO;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class Om10DAO extends EgovAbstractMapper {

    public List<Om10VO> selectOmMtlrClList(EgovMap map) {
        return selectList("om10.selectOmMtlrClList", map);
    }

    public int insertOmMtlrClLst(EgovMap map) {
        return insert("om10.insertOmMtlrClLst", map);
    }

    public int updateOmMtlrClLst(EgovMap map) {
        return update("om10.updateOmMtlrClLst", map);
    }

    public List<CodeVO> selectOmMtlrClCombo(EgovMap map) throws Exception {
        return selectList("om10.selectOmMtlrClCombo", map);
    }

    public List<Om10VO> selectHomsList(EgovMap map) {
        return selectList("om10.selectHomsList", map);
    }

    public List<Om10VO> selectOmMtlrMstList(EgovMap map) {
        return selectList("om10.selectOmMtlrMstList", map);
    }

    public int insertOmMtlrMstLst(EgovMap map) {
        return insert("om10.insertOmMtlrMstLst", map);
    }

    public int updateOmMtlrMstLst(EgovMap map) {
        return update("om10.updateOmMtlrMstLst", map);
    }
}