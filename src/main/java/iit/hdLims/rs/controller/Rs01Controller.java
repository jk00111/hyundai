package iit.hdLims.rs.controller;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.rs.service.Rs01Service;
import iit.hdLims.rs.vo.Rs01VO;
import iit.hdLims.rs.vo.Rs05VO;
import iit.hdLims.util.CommonUtil;
import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.List;

@Controller
public class Rs01Controller {

    private static final Logger log = LogManager.getLogger();

    @Autowired
    private Rs01Service service;

    /**
     * 표준균주 관리 화면 이동
     *
     * @return "/rs/rs0101M"
     * @throws Exception
     */
    @RequestMapping("rs/rs0101M.lims")
    public String rs0101M(Model model, Rs01VO rs01VO) throws Exception {
        model.addAttribute("rs01VO", rs01VO);
        return "/rs/rs0101M";
    }

    /**
     * 표준균주 관리 등록 팝업 화면 이동
     *
     * @return "/rs/rs0101P"
     * @throws Exception
     */
    @RequestMapping("rs/rs0101P.lims")
    public String rs0101P(Model model, Rs01VO rs01VO) throws Exception {
        model.addAttribute("rs01VO", rs01VO);
        return "/rs/pop/rs0101P";
    }

    /**
     * 표준균주 관리 등록 팝업 저장
     *
     * @return int
     * @throws Exception
     */
    @RequestMapping("rs/rs0101Psave.lims")
    @ResponseBody
    public int rs0101Psave(Rs01VO rs01VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs01VO);
        return service.rs0101Psave(map);
    }

    /**
     * 표준균주 관리 팝업 조회
     *
     * @return List<Rs01VO>
     * @throws Exception
     */
    @RequestMapping("rs/selectRs0101Plist.lims")
    @ResponseBody
    public List<Rs01VO> selectRs0101Plist(Rs01VO rs01VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs01VO);
        return service.selectRs0101Plist(map);
    }

    /**
     * 연구원 목록 팝업 조회
     *
     * @return List<Rs01VO>
     * @throws Exception
     */
    @RequestMapping("rs/selectRs0102Plist.lims")
    @ResponseBody
    public List<Rs01VO> selectRs0102Plist(Rs01VO rs01VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs01VO);
        return service.selectRs0102Plist(map);
    }

    /**
     * 표준균주 관리 등록 팝업 화면 이동
     *
     * @return "/rs/rs0101P"
     * @throws Exception
     */
    @RequestMapping("rs/rs0102P.lims")
    public String rs0102P(Model model, Rs01VO rs01VO) throws Exception {
        model.addAttribute("rs01VO", rs01VO);
        return "/rs/pop/rs0102P";
    }

    /**
     * 표준균주 관리 저장
     *
     * @return int
     * @throws Exception
     */
    @RequestMapping("rs/rs0101Msave.lims")
    @ResponseBody
    public int rs0101Msave(Rs01VO rs01VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs01VO);
        return service.rs0101Msave(map);
    }

    /**
     * 표준균주 관리 조회
     *
     * @return List<Rs01VO>
     * @throws Exception
     */
    @RequestMapping("rs/selectRs0101Mlist.lims")
    @ResponseBody
    public List<Rs01VO> selectRs0101Mlist(Rs01VO rs01VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs01VO);
        return service.selectRs0101Mlist(map);
    }

    /**
     * 표준균주 계대 화면 이동
     *
     * @return "/rs/rs0201M"
     * @throws Exception
     */
    @RequestMapping("rs/rs0201M.lims")
    public String rs0201M(Model model, Rs01VO rs01VO) throws Exception {
        model.addAttribute("rs01VO", rs01VO);
        return "/rs/rs0201M";
    }

    /**
     * 표준균주 관리 표쥰용 조회
     *
     * @return List<Rs01VO>
     * @throws Exception
     */
    @RequestMapping(value = "rs/selectRsStdList.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<Rs01VO> selectRsStdList(Model model, @RequestBody Rs01VO rs01VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs01VO);
        return service.selectRsStdList(map);
    }

    /**
     * 표준균주 관리 작업용 조회
     *
     * @return List<Rs01VO>
     * @throws Exception
     */
    @RequestMapping(value = "rs/selectRsWorkList.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<Rs01VO> selectRsWorkList(Model model, @RequestBody Rs01VO rs01VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs01VO);
        return service.selectRsWorkList(map);
    }

    /**
     * 표준균주 관리 계대 조회
     *
     * @return List<Rs01VO>
     * @throws Exception
     */
    @RequestMapping(value = "rs/selectRsPasgList.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<Rs01VO> selectRsPasgList(Model model, @RequestBody Rs01VO rs01VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs01VO);
        return service.selectRsPasgList(map);
    }

    /**
     * 표준균주 관리 표준용, 작업용 목록 저장
     *
     * @return List<Rs01VO>
     * @throws Exception
     */
    @RequestMapping(value = "rs/updateRs0201M.lims", method = RequestMethod.POST)
    @ResponseBody
    public int updateRs0201M(Model model, @RequestBody Rs01VO rs01VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs01VO);
        return service.updateRs0201M(map);
    }

    /**
     * 표준균주 분석일지 팝업 화면 이동
     *
     * @return "/rs/rs0103P"
     * @throws Exception
     */
    @RequestMapping("rs/rs0103P.lims")
    public String rs0103P(Model model, Rs05VO rs05VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        if (map.get("strinMstCd") != null && !"".equals(map.get("strinMstCd"))) {
            map = service.selectRsStrinDiar(map);
        }
        model.addAttribute("rs05VO", map);
        return "/rs/pop/rs0103P";
    }

    /**
     * 표준균주 분석일지 팝업 저장
     *
     * @return int
     * @throws Exception
     */
    @RequestMapping(value = "rs/rs0103Psave.lims", method = RequestMethod.POST)
    @ResponseBody
    public int rs0103Psave(Model model, @RequestBody Rs05VO rs05VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return service.rs0103Psave(map);
    }

    /**
     * 표준균주 분석일지 팝업 상세조회
     *
     * @return List<Rs05VO>
     * @throws Exception
     */
    @RequestMapping(value = "rs/selectRsStrinDiarDtl.lims", method = RequestMethod.POST)
    @ResponseBody
    public List<Rs05VO> selectRsStrinDiarDtl(Model model, @RequestBody Rs05VO rs05VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return service.selectRsStrinDiarDtl(map);
    }

    /**
     * 표준균주 분석일지 팝업 승인여부
     *
     * @return boolean
     * @throws Exception
     */
    @RequestMapping("rs/cofmRs0103P.lims")
    @ResponseBody
    public boolean cofmRs0103P(Model model, Rs05VO rs05VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return service.cofmRs0103P(map);
    }

    /**
     * 표준균주 분석일지 팝업 승인요청
     *
     * @return int
     * @throws Exception
     */
    @RequestMapping(value = "rs/updateCofmRs0103P.lims", method = RequestMethod.POST)
    @ResponseBody
    public int updateCofmRs0103P(Model model, @RequestBody Rs05VO rs05VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return service.updateCofmRs0103P(map);
    }

    // 표준 균주 기술 책임자 팝업
    @RequestMapping(value = "rs/rs0104P.lims", method = RequestMethod.GET)
    public String searchSkillIdListPopUp() {
        return "/rs/pop/rs0104P";
    }

    @RequestMapping(value = "rs/selectRs0104P.lims", method = RequestMethod.POST)
    @ResponseBody
    public ResponseEntity<List<Rs01VO>> getRs0104PData(@RequestBody Rs01VO vo) {
        return new ResponseEntity<>(service.selectRs0104P(vo), HttpStatus.OK);
    }
}
