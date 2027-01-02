Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886470;
	b=t8NNI04P1IgY2YsycwaGtCXpFqFaBnRIXp/iM0VGmf3SYUfAOSUPfCLubJLoIl6Yz6xG
	 NGR6Leku1tJIuk02JxU1H2K1GNUh9yoDlq3JN4/e60fnuSkUM5hjIDqJeUFQTptTEzi02
	 1UjfS+aHZjM6+Y2rUmRMwyvWCd61c+2paj1WUY+EV8pUSl5K4o7/Xy7ZYTxFDD6GM2T0R
	 XP/3j9qRE+cSCcxm64VcvC6CNt5CHDVvBR68HDsBzH6ud+f9+7duoazt+17bPsDhCaMR6
	 lK48Cjn6NIqGhU7pUNB4l89DveKmjLRDyDurgooZtjrfH3OAr4ZWIXQ4TILif4ZbWwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qnoxpgreAxGJ/X/g4SfS84peYNoU+qpH+FoSgr2jzME=;
	b=utrNmwzSQrRL6GMg54SClC2aUblc0ujODdDlBSSFO6tSvx4Ag6gZcGvJwPQspI8zBop9
	 493roPDDyx+yLzexpRzd7z32BscKFyZx3HqsZb0ymC+iF+LOVvAijGmjmgjzwfXBSmUad
	 3kg8TZJwhXqnULzPwoQVANp6WSOVAkm2FypDWAp/wZoI+TJJ/lwj+nFqYLhJvksV4vED+
	 g9TOXs+n7DwshG3B18dYQmqjVKlfwgv/o0PhwYi0sHPoqF5BGqam6FBxkrc+ilczXHO5x
	 /xrfWC5Ev8EBaXA6xUZm3ixIgVnHsh5yNWnFqVn6qEKHchwm2rmbnKZYinhIVSzlx2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbMh8DEs;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9187E606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 10:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9187E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbMh8DEs
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso70043975e9.1
        for <io-uring@vger.kernel.org>; Sat, 02 Jan 2027 02:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798886468; x=1799491268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qnoxpgreAxGJ/X/g4SfS84peYNoU+qpH+FoSgr2jzME=;
        b=QbMh8DEsgDXT1TkLXNL2BJ835CeVTAz0KWx7+ZXprpTyRt5UiBClExDS2WrfdEKQJn
         Y+tuz4Amd1L0YRArta+BA3boyvuGwJmKfSUJACcMFP/C/Qxdt+lAgCHD/5Ek+5JlOvhy
         E73S8VGSMQCv6mmdrndlrjtPCvNGL9xQVJuVkHmac+2a81LBk6uG6JKp0rzy4sIe9+SS
         Ypx15D03H1p3XIZzUaE0YW8uPYW/lb/LjlRjBSwawyBrjQKBSUTmNWNhrkZw062A9X/A
         c6kGMFyzrTe9VYv56nHOLY1Q+r5kinTwCr6Y2WEV9Vi0leRdHnID2+G5zsRhatwrW/Wa
         vymA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886468; x=1799491268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qnoxpgreAxGJ/X/g4SfS84peYNoU+qpH+FoSgr2jzME=;
        b=YELJ0f9oassoAkc7FWbFQd1bIyycNdgpmIctq5cwTuDJcGWZu/xT3MkhChhhJaM2UC
         AsKoaOKF/RmGgQ8pJhxPmDZpcXx89ycJxIdW3Ef6d4PzHzROQhHKTg2cPWu4WGGHkDYI
         ROiIO0FIcDGgbCx0tr6oPffxJkfb6PhxFHN8Y6swz7gzObnaP0Do9K2715jyd0DiUeFx
         6ZFB+w1Wh/31bv8jQAD7qr2awABhWwV2xxi4gMP3fl31QnQodudfxGSP6YJf++v6MbLF
         Ew+kkboVorkalA5jaEwQZ+rLblxwoqRNAlZzC8LF2ktvLGFuFFAoGSnvMXhrNvzx/L5T
         0muA==
X-Gm-Message-State: AB4q+uGPOr0i00uVFLPBd+If5zWz2Lg2+HTUfkjOH37ZOvOpSoGjRZUB
	G6urjYoHoCgfgJjqvmtSMLLBCCkNMYS0Vwk5/JYAwz8F5WzyT7Rz1/C5
X-Gm-Gg: AZFdTZd5G8HafROofEjFyJi5jPsCHNxNkbvWPf5OzpdcHhbj0cDM51Pg85UYSrHuJjY
	cSzMJjVVyseUC6Jb4AKMfw6xEnKCEHU5hb2UGJor4m93SONWx8iwJn9VQsv0Ty6NYBZXQSbtRgn
	mpN15v7TWFg6+0JhDisdjFISvzHr2L1nDPlpBDpvF7gfHhpc7bSdsJDBYx19JbujW0GyaFqmQN1
	UXJnGDlmNOmkk6tEpNK8XMfqUWjpRC103vvjYESBXRWiXQTeSn+IMzkH1m7rk5jWDI+IOWl7asD
	6B13vIMyigfeSiN4gQtvc2XnS/fagtwLALIaDWHRAovNce+6UayxRQktXaztLkDPoZtbbBl7py/
	IZQ+K9TkFvta/VfGtfU0XH16uBmwbsJSomYOnKyPzqLaQHY+as1gUom5jmWWOp52EvKZ1sG0/dh
	0982PhE1l3Mwt/OXCFxnpy+3Dcm/5SBXj174SRO9F4TD7E5sbpNgsMcGRJTYYD0BATAUUSmk0H6
	Qj2w+aj5i2vkc8PBj8rgWb2HhL2sh8MS6H7joo5EnbpQpP3m32xfMs9T/5L2VCh0CnIdtOgQhCG
	viLPVCZpQaFxTSJA1nN91/SSExep6dQLn7/4E2n0VagDjptZKBz72Uv695JQRNUasdyPSIW6FKj
	Vx0rCRfm/+DFmWIN6xZd8dpHWbYfzJ2Hzsc8e109xjv3UMJbiAfjq0cI/br7eHOKLb9Ne2jrij5
	hWQfzAVQ==
X-Received: by 2002:a05:600d:82c3:b0:4bf:4739:8248 with SMTP id 5b1f17b1804b1-4bf47398454mr109795385e9.35.1798886467759;
        Sat, 02 Jan 2027 02:41:07 -0800 (PST)
Received: from adethya-Blade-17-2022-RZ09-0423 (cpc88293-woki8-2-0-cust111.6-2.cable.virginm.net. [82.2.64.112])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm925713915e9.1.2027.01.02.02.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:41:06 -0800 (PST)
From: Adethya Srinivasan <adet383@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	Yang Xiuwei <yangxiuwei@kylinos.cn>
Subject: [PATCH] io_uring/rw: don't fail a resumed IOPOLL request that completes in full
Date: Sat,  2 Jan 2027 10:41:01 +0000
Message-ID: <20270102104035.092533f4d23b-1-adet383@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

io_complete_rw_iopoll() compares the result of the whole request, which
is res plus io->bytes_done, with req->cqe.res, which holds only the
length of the last issue. The two differ for a request that was resumed
after a partial transfer and then transferred all of the rest.

Since commit 4d3db66c5363 ("io_uring/rw: fail soft links on IOPOLL short
or error IO") such a difference calls req_set_fail(). The CQE reports the
full length, but requests linked with IOSQE_IO_LINK are cancelled with
-ECANCELED. Before that commit the difference only caused the total to be
stored in cqe.res.

This was seen with an IOPOLL read of a partly cached file on ext4 mounted
with data=journal, where O_DIRECT reads are served by the buffered read
path: the nonblocking attempt returns the cached part and io-wq reads the
rest. ext4 fs-verity files and some f2fs files fall back to buffered
reads too, but were not tested.

Compare the result of this issue with the length of this issue to decide
whether to fail the request, as __io_complete_rw_common() does without
IOPOLL, and keep storing the total in cqe.res. A request whose last issue
is short or fails still breaks the link.

Found by LLM-assisted static review and reproduced in QEMU.

The commit being fixed has been backported to stable trees. The total is
only compared in trees that also have commit c554246ff4c6 ("io_uring/rw:
preserve partial result for iopoll"), which the 6.12 and newer stable
trees do. The 6.1 and 6.6 backports of the fixed commit compare res
itself and do not need this, hence the version in the stable tag. Trees
without commit e3ab1970f8ed ("io_uring: use
io_req_{set,clear,switch}_flags()"), such as 7.4, set req->flags directly
on the reissue line and need the context adjusted.

Fixes: 4d3db66c5363 ("io_uring/rw: fail soft links on IOPOLL short or error IO")
Cc: stable@vger.kernel.org # 6.12+
Signed-off-by: Adethya Srinivasan <adet383@gmail.com>
---
 io_uring/rw.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/io_uring/rw.c b/io_uring/rw.c
index 66396f9a2e00..795f01c2e469 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -609,10 +609,12 @@ static void io_complete_rw_iopoll(struct kiocb *kiocb, long res)
 	if (kiocb->ki_flags & IOCB_WRITE)
 		io_req_end_write(req);
 
-	if (res == -EAGAIN && io_rw_should_reissue(req))
+	if (res == -EAGAIN && io_rw_should_reissue(req)) {
 		io_req_set_flags(req, REQ_F_REISSUE | REQ_F_BL_NO_RECYCLE);
-	else if (unlikely(final_res != req->cqe.res)) {
-		req_set_fail(req);
+	} else {
+		/* cqe.res is what was left for this issue, not the total */
+		if (unlikely(res != req->cqe.res))
+			req_set_fail(req);
 		req->cqe.res = final_res;
 	}
 

base-commit: 7608734c1361e30b96e21a0d55cb599f4c7abd6a
-- 
2.43.0

