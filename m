Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301335;
	b=agiWihca72fyTZsaCaM9piEgf0O3J97duQC7edYpJ9q4witTdXvhwdaAVyv3NndvF3ex
	 TVOaQfFqwmzrrnFFgftgBxp3+ucieRJ66V4CLvLYxa0AK/pap8bfAhCtKJ+PJRwhyBGXd
	 DOEdXP1NEOd9n109r6HX+w+TuyHts28TFnUg1MewfZdkyTJ9aMZVi3rO6vddT8tZbIq1y
	 NWE8PjVsXYqJPU3fffVPCKBvLx8n9dNXyJj2ObJe/DdqB96cuiJvTf0WN5RXOQScEUKXW
	 Ao7eb+F3oVCHXIV4Pa5vmwbraZt94ndnZmbVTm49dz5TCcaDScdRtGcvcJHSExEJMLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=89TRGIH3rD9SLOlqjfXLYyniYkHV9pYIOTTm5UeXA1Y=;
	b=jYxWCRSkUU3huhqXt2OIwSA3sjQNLliS+T81WmBJYh5QsBHn6MNTNe4a2gbPQNXV7Bkq
	 JArmL2xaEpWsqLG9h+9k/KyLmY+X5i0gYhk4PfFJqglLuDhw03d3ZK+Nj24C/5lMEypfL
	 iSfUqU0QgCO8Mw4KWRgDKPyd4BJhsu3BH7qAl25zy/NsOKTkz0pHmeD1TUZWgkubJO/Ir
	 jHFg0ztIbciYn4hZfilWIExNirMfm/0S6NzLidZ3BeavKZwsfNdnsFRRfrct8rRZyPIdJ
	 uUg7PW7eDsPKrtEaY5Ou+qhqRcqdkjh5XWACfLeQOl3f1hrUhag74bOdMvoQnYtFbbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WVjW6/YX";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F2AF606A322
	for <io-uring@vger.kernel.org>; Thu,  3 Dec 2026 12:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F2AF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVjW6/YX
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so148064185e9.2
        for <io-uring@vger.kernel.org>; Thu, 03 Dec 2026 04:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796301333; x=1796906133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=89TRGIH3rD9SLOlqjfXLYyniYkHV9pYIOTTm5UeXA1Y=;
        b=WVjW6/YXWzYDwJjuC7LFtrpU0Hr1sy/A9hbXy4fTRVrSr/2nGcYjo6B+s4BUsSuhfb
         J8tzVop2/EzfT2ycqq0phEqLcf0TOtY6vxUU+hU8go1VDAr/77jDMNeUeOWzimYzOLp/
         k37yQe9LMOyzM/14/xN3iU83l8DpYYuqqkZgzYd8APn2tDfBxeQMVkbtli1mctqfRGl0
         VKzdCKtleuVojcd6msZIGb5BB0B6vB/tHjcGxNeL7NNvZm+CXfUcRDfYLyB2+X9Yn5PM
         XWJoDT1QeXo6493CcqBlddpJVF/a56i71kjZEd9ZWYd9438GeqPSiHCakbRYxYWJbT2G
         klfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301333; x=1796906133;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=89TRGIH3rD9SLOlqjfXLYyniYkHV9pYIOTTm5UeXA1Y=;
        b=QZbnDRkALgrO7gycjq76+Xekj5XWw9AgJ2bCH4bFW3PinbwRFPNSkdUbK2k5NwwTqg
         UqDoao6HmVPE4kT2A0h6GL5fcBLLaXlGwj1FlCbZ/WshLSN0Ig3sWFICtEe1sKNipFyw
         dRNWKmf7q89/JJh2wFNY+6I+4agbNaxw93LN9wWs1pThYet1lIAqvqbHCYCgG49UuHv1
         VNng04YrMY2qvt/wxRZBlz0gEUWye00G4TIO04qN44i3BpfodeaDDNaB25R/6e0zORXf
         ntyqvj0BdsKd1ARtoOBBsjRkLyycms0MmbQLQzwAJoE4sjM4sR+ilIWdISJemwSduEuu
         E6iQ==
X-Gm-Message-State: APuU4Z9iWqs6v9IcvbUCfp2RlKcDawpzKToVBMiyE7lQNh9YBr7c+pIW
	A1wEY8ia9nL5Omx8tmhoIlqkFvFDq3iohwyoq5FJkUHwEYsWoOLGn9Dx4wuU7A==
X-Gm-Gg: AZFdTZfOhEgvQWrFvITtS+bXHbZuJdFBHrWMeSkZlJWETr2rNYfeP/N0LlK5VokId3G
	yUYOKVuWZ80GoFccCnc+ffGXhzQcrHQFJiiMgVmlPWTL9ERH8VYgRkRXryc8Sl/eeP3nGl1ZUEa
	1bn1GpAz5JvDVetqt6wXF5UxifchrTfOxpAdBSP61+yV5kRpboPqfTuIJhzYLQhHUIoRwNoo/FW
	uU4ldzNCsfOQ/T9Fnn1cX9f7I+R1FZDEUnRBtvpyvuSEvuKtv40tUHfvgUzXtP5+Bcgn4Xyoilm
	Jy8udg37OTVIwnct0iwf0YLGz85OgSANdbFdUsjvm+19XOA1MyHuQWv0/6cGG5ummApHfdzBkID
	+iaJ4thvvVep6YpNla/++BH01JNLF04+WsUDw2iAvE2dR4EoV4vEeV1PioUiKer0llOkPTo9eUi
	uX5DSeLcgkrTZkH+odw4+LiHqI+af4bv3z0Nm2SKNFcnYUpnI4JvaoueiTRll4xyIHa3GkPwCuU
	d3ujK/AJ5apITgANGlQOPi+F2FQ/NQTRfcjxtL7RYFh5j/KKniXOCOskvFRrggeBorfEi7XpIc7
	i6EPy7+k/stnhTN3g+3UGidBiQG+eNTpmS9o+wc/l+pPLs05JN669W8o7k3Dl+/VUHNr20DQ1aU
	4yNUiRIgL0q6jlnxlrGcdFuvmv6LsIKA=
X-Received: by 2002:a05:600c:c4a6:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bbe0c607c6mr41790035e9.17.1796301333572;
        Thu, 03 Dec 2026 04:35:33 -0800 (PST)
Received: from 127.mynet ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm775395565e9.2.2026.12.03.04.35.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:35:31 -0800 (PST)
From: Pavel Begunkov <asml.silence@gmail.com>
To: io-uring@vger.kernel.org
Cc: asml.silence@gmail.com,
	tushar.gohad@intel.com,
	william.power@intel.com,
	axboe@kernel.dk
Subject: [PATCH liburing 1/1] Sync io_uring.h with dmabuf regbuf
Date: Thu,  3 Dec 2026 12:35:21 +0000
Message-ID: <b69e4a4590d74247e0708d257fd720ab65207f87.1796301154.git.asml.silence@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add uapi symbols for dmabuf buffer registration.

Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
---
 src/include/liburing/io_uring.h | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/src/include/liburing/io_uring.h b/src/include/liburing/io_uring.h
index b9ec1ebf..4cd2a546 100644
--- a/src/include/liburing/io_uring.h
+++ b/src/include/liburing/io_uring.h
@@ -631,6 +631,7 @@ struct io_uring_params {
 #define IORING_FEAT_MIN_TIMEOUT		(1U << 15)
 #define IORING_FEAT_RW_ATTR		(1U << 16)
 #define IORING_FEAT_NO_IOWAIT		(1U << 17)
+#define IORING_FEAT_REGBUF_TYPES	(1U << 18)
 
 /*
  * io_uring_register(2) opcodes and arguments
@@ -783,6 +784,35 @@ struct io_uring_rsrc_update2 {
 	__u32 resv2;
 };
 
+/* struct io_uring_rsrc_update2::flags */
+enum io_uring_rsrc_reg_flags {
+	/*
+	 * Use the extended descriptor format for buffer updates,
+	 * see struct io_uring_regbuf_desc
+	 */
+	IORING_RSRC_UPDATE_EXTENDED		= 1U << 1,
+};
+
+/* Buffer registration type, passed in struct io_uring_regbuf_desc::type */
+enum io_uring_regbuf_type {
+	IO_REGBUF_TYPE_EMPTY,
+	IO_REGBUF_TYPE_UADDR,
+	IO_REGBUF_TYPE_DMABUF,
+
+	__IO_REGBUF_TYPE_MAX,
+};
+
+struct io_uring_regbuf_desc {
+	__u32 type; /* enum io_uring_regbuf_type */
+	__u32 flags;
+	__u64 size;
+	__u64 uaddr;
+
+	__s32 dmabuf_fd;
+	__s32 target_fd;
+	__u64 __resv[6];
+};
+
 /* Skip updating fd indexes set to this value in the fd table */
 #define IORING_REGISTER_FILES_SKIP	(-2)
 
-- 
2.56.1

